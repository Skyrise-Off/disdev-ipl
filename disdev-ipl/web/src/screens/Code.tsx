/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
import { useEffect, useMemo, useRef, useState, type CSSProperties, type ReactNode } from 'react';
import { Button, Icon, Spinner } from '../ui';
import { useT } from '../lib/locale';
import { fetchNui } from '../lib/nui';
import { CODE_FORMATS, codeLines, codePieces, copyText, readFormat, writeFormat, type CodeLine } from '../lib/code';
import type { CodeFormat, InteriorDetail, SnippetReply } from '../types';

/** wait before asking the text again (a click applies at once, then the server answer comes: one request) */
const ASK_MS = 150;
const COPIED_MS = 2000;
// literal keys only (texts check)
const LABEL: Record<CodeFormat, string> = { config: 'code_config', script: 'code_script', natives: 'code_natives' };
const HELP: Record<CodeFormat, string> = { config: 'code_help_config', script: 'code_help_script', natives: 'code_help_natives' };

interface Snippet {
  /** what was asked (format + state of the place) */
  key: string;
  ok: boolean;
  text: string;
  empty: boolean;
}

/**
 * « Code » (folded by default): the configuration of the place as Lua to paste, in three formats. The text is
 * built by the Lua client from its own catalogue (callback `snippet`); asked only while unfolded, again after each
 * change of the place. Copy is done here (hidden textarea), no server call.
 */
export function CodeSection({ detail }: { detail: InteriorDetail }) {
  const t = useT();
  const [open, setOpen] = useState(false);
  const [format, setFormat] = useState<CodeFormat>(readFormat);
  const [snippet, setSnippet] = useState<Snippet | null>(null);
  const [slow, setSlow] = useState(false);
  const [copy, setCopy] = useState<'idle' | 'done' | 'failed'>('idle');
  const frame = useRef<HTMLPreElement>(null);
  const noteRef = useRef<HTMLParagraphElement>(null);
  const copyTimer = useRef(0);
  const { id, choices, enabled } = detail;
  const stateKey = `${format}|${enabled ? 1 : 0}|${JSON.stringify(choices)}`;

  useEffect(() => {
    if (!open) return;
    let live = true;
    const ask = window.setTimeout(async () => {
      const reply = await fetchNui<SnippetReply>('snippet', { id, format, choices, enabled });
      if (!live) return;
      const ok = !!reply?.ok && typeof reply.text === 'string';
      setSnippet({ key: stateKey, ok, text: ok ? reply!.text! : '', empty: ok && reply!.empty === true });
    }, ASK_MS);
    const spin = window.setTimeout(() => live && setSlow(true), ASK_MS + 150);
    return () => {
      live = false;
      window.clearTimeout(ask);
      window.clearTimeout(spin);
      setSlow(false);
    };
    // choices and enabled are inside stateKey
  }, [open, id, stateKey]);

  useEffect(() => () => window.clearTimeout(copyTimer.current), []);
  // the refusal is read under the code: brought into view (never hidden under the footer of the panel)
  useEffect(() => {
    if (copy === 'failed') noteRef.current?.scrollIntoView({ block: 'nearest' });
  }, [copy]);
  // a new text: the copy state of the old one is gone
  useEffect(() => setCopy('idle'), [snippet?.text]);

  const lines = useMemo(() => codeLines(snippet?.text ?? ''), [snippet?.text]);
  const waiting = !snippet || snippet.key !== stateKey;

  const pick = (f: CodeFormat) => {
    setFormat(f);
    writeFormat(f);
  };
  const doCopy = () => {
    if (!snippet?.ok || snippet.empty) return;
    window.clearTimeout(copyTimer.current);
    if (copyText(snippet.text)) {
      setCopy('done');
      copyTimer.current = window.setTimeout(() => setCopy('idle'), COPIED_MS);
    } else {
      // refused by the browser of the game: the text is selected, Ctrl+C works
      setCopy('failed');
      if (frame.current) window.getSelection()?.selectAllChildren(frame.current);
    }
  };

  const canCopy = !waiting && !!snippet?.ok && !snippet.empty;
  const empty = !!snippet?.empty && !waiting;
  const note = copy === 'failed' ? t('code_copy_failed') : empty ? t('code_nothing') : '';

  return (
    <div className={`ipl-more ipl-code${open ? ' is-open' : ''}`}>
      <div className="ipl-code__head">
        <button type="button" className="ipl-more__toggle" aria-expanded={open} onClick={() => setOpen((v) => !v)}>
          <Icon name={open ? 'caret-down' : 'caret-right'} />
          <span>{t('code')}</span>
        </button>
        {open && (
          <Button variant="primary" size="sm" icon={copy === 'done' ? 'check' : 'copy'} className="ipl-code__copy" disabled={!canCopy} onClick={doCopy}>
            {copy === 'done' ? t('code_copied') : t('code_copy')}
          </Button>
        )}
      </div>
      {open && (
        <div className="ipl-code__body">
          <div className="ipl-seg-fill" role="radiogroup" aria-label={t('code')}>
            {CODE_FORMATS.map((f) => (
              <button key={f} type="button" role="radio" aria-checked={f === format} className={`ipl-seg-fill__opt${f === format ? ' is-active' : ''}`} onClick={() => f !== format && pick(f)}>
                {t(LABEL[f])}
              </button>
            ))}
          </div>
          {!empty && <p className="ipl-help">{t(HELP[format])}</p>}

          {snippet && !snippet.ok && !waiting ? (
            <p className="ipl-help is-error" role="alert">
              {t('err_generic')}
            </p>
          ) : (
            <div className={`ipl-code__box${waiting ? ' is-waiting' : ''}${snippet?.empty ? ' is-empty' : ''}`}>
              {/* one block per line: a long line wraps under itself, indented (never cut inside a word) */}
              <pre ref={frame} className="ipl-code__frame" tabIndex={0} aria-label={t('code')} aria-busy={waiting}>
                {lines.map((line, n) => (
                  <span key={n} className="ipl-code__line" style={{ '--ipl-code-indent': line.indent } as CSSProperties}>
                    <LinePieces line={line} />
                  </span>
                ))}
              </pre>
              {waiting && slow && (
                <span className="ipl-code__spin">
                  <Spinner />
                </span>
              )}
            </div>
          )}

          {note && (
            <p ref={noteRef} className={`ipl-help${copy === 'failed' ? ' is-error' : ''}`} role={copy === 'failed' ? 'alert' : 'status'}>
              {note}
            </p>
          )}
        </div>
      )}
    </div>
  );
}

const TOKEN_CLASS = { code: 'ipl-code__w', comment: 'ipl-code__w ipl-code__comment', string: 'ipl-code__w ipl-code__string' } as const;
/** code characters after which a line may wrap (same list as codePieces) */
const CUT_AFTER = ']:(,{';

/**
 * One line of code: every word drawn in one piece (never cut), a line may wrap only at spaces and at the <wbr>
 * between two words (token limits, see codePieces). The text of the frame stays the source text (copy, Ctrl+C).
 */
function LinePieces({ line }: { line: CodeLine }) {
  const out: ReactNode[] = [];
  let prev: { token: number; text: string } | null = null;
  line.tokens.forEach((tk, ti) => {
    codePieces(tk).forEach((p, pi) => {
      const key = `${ti}.${pi}`;
      if (p.kind === 'space') {
        out.push(p.text);
        prev = null;
        return;
      }
      const after: { token: number; text: string } | null = prev;
      if (after && (after.token === ti || (line.tokens[after.token].kind === 'code' && CUT_AFTER.includes(after.text.slice(-1))))) out.push(<wbr key={`w${key}`} />);
      out.push(
        <span key={key} className={TOKEN_CLASS[tk.kind]}>
          {p.text}
        </span>,
      );
      prev = { token: ti, text: p.text };
    });
  });
  return <>{out}</>;
}
