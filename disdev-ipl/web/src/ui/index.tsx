/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
// Common components of the menu (DisDev design system, the parts the menu uses; classes in styles/components.css).
import { useEffect, useRef, type ButtonHTMLAttributes, type ElementType, type HTMLAttributes, type ReactNode } from 'react';
import { Icon } from './Icon';

export { Icon };

const cx = (...c: (string | false | null | undefined)[]) => c.filter(Boolean).join(' ');

type Space = 1 | 2 | 3 | 4 | 5 | 6;
type Box = HTMLAttributes<HTMLElement> & { as?: ElementType; gap?: Space; align?: 'start' | 'baseline'; justify?: 'between' | 'end' };

/** Vertical pile. */
export function Stack({ as: Tag = 'div', gap, align, justify, className, ...rest }: Box) {
  return <Tag className={cx('dd-stack', className)} data-gap={gap} data-align={align} data-justify={justify} {...rest} />;
}
/** One horizontal line (the child that shrinks carries .dd-grow). */
export function Inline({ as: Tag = 'div', gap, align, justify, className, ...rest }: Box) {
  return <Tag className={cx('dd-inline', className)} data-gap={gap} data-align={align} data-justify={justify} {...rest} />;
}
/** Row that wraps. */
export function Cluster({ as: Tag = 'div', gap, align, justify, className, ...rest }: Box) {
  return <Tag className={cx('dd-cluster', className)} data-gap={gap} data-align={align} data-justify={justify} {...rest} />;
}

type ButtonProps = ButtonHTMLAttributes<HTMLButtonElement> & {
  variant?: 'primary' | 'secondary' | 'ghost' | 'danger' | 'link';
  size?: 'sm' | 'md';
  icon?: string;
};

export function Button({ variant = 'secondary', size = 'md', icon, className, children, type = 'button', ...rest }: ButtonProps) {
  return (
    <button type={type} className={cx('dd-btn', `dd-btn--${variant}`, size === 'sm' && 'dd-btn--sm', className)} {...rest}>
      {icon && <Icon name={icon} />}
      {children}
    </button>
  );
}

/** Square button with only an icon: the label is read by screen readers and shown as a tooltip. */
export function IconButton({ icon, label, className, ...rest }: Omit<ButtonProps, 'children'> & { icon: string; label: string }) {
  return (
    <Button variant="ghost" className={cx('dd-icon-btn', className)} aria-label={label} title={label} {...rest}>
      <Icon name={icon} />
    </Button>
  );
}

export function Switch({
  on,
  label,
  hideLabel,
  disabled,
  onChange,
}: {
  on: boolean;
  label: string;
  hideLabel?: boolean;
  disabled?: boolean;
  onChange: (on: boolean) => void;
}) {
  return (
    <button
      type="button"
      role="switch"
      aria-checked={on}
      aria-label={hideLabel ? label : undefined}
      className={cx('dd-switch', on && 'is-on')}
      disabled={disabled}
      onClick={() => onChange(!on)}
    >
      <span className="dd-switch__track">
        <span className="dd-switch__knob" />
      </span>
      {!hideLabel && <span className="dd-switch__text">{label}</span>}
    </button>
  );
}

export interface SegOption<V> {
  value: V;
  label: string;
}

/** One choice among a few (radio group). */
export function Segmented<V extends string | number | boolean>({
  options,
  value,
  label,
  disabled,
  onChange,
  onHover,
}: {
  options: SegOption<V>[];
  value: V;
  label: string;
  disabled?: boolean;
  onChange: (value: V) => void;
  onHover?: (value: V | null) => void;
}) {
  return (
    <div className="dd-seg" role="radiogroup" aria-label={label} onMouseLeave={() => onHover?.(null)}>
      {options.map((o) => {
        const active = o.value === value;
        return (
          <button
            key={String(o.value)}
            type="button"
            role="radio"
            aria-checked={active}
            className={cx('dd-seg__opt', active && 'is-active')}
            disabled={disabled}
            onClick={() => !active && onChange(o.value)}
            onMouseEnter={() => onHover?.(o.value)}
          >
            {active && <Icon name="check" />}
            {o.label}
          </button>
        );
      })}
    </div>
  );
}

/** Information line (persistence off, custom MLO, unavailable interior). */
export function Banner({ tone = 'info', children }: { tone?: 'info' | 'warning'; children: ReactNode }) {
  return (
    <div className={cx('dd-banner', tone === 'warning' && 'dd-banner--warning')} role="status">
      <Icon name={tone === 'warning' ? 'warning-circle' : 'info'} />
      <div className="dd-banner__text">{children}</div>
    </div>
  );
}

/** Waiting mark (decorative: the control it belongs to stays readable). */
export function Spinner() {
  return <span className="dd-spinner" aria-hidden="true" />;
}

/**
 * Confirmation window: centred over a dark veil, the window never moves (only the veil fades). Escape and the veil
 * cancel; the first button gets the focus.
 */
export function ConfirmModal({
  title,
  body,
  confirmLabel,
  cancelLabel,
  danger,
  onConfirm,
  onCancel,
}: {
  title: string;
  body?: ReactNode;
  confirmLabel: string;
  cancelLabel: string;
  danger?: boolean;
  onConfirm: () => void;
  onCancel: () => void;
}) {
  const cancelRef = useRef<HTMLButtonElement>(null);
  useEffect(() => {
    cancelRef.current?.focus();
  }, []);
  return (
    <div className="dd-modal-wrap" onMouseDown={(e) => e.target === e.currentTarget && onCancel()}>
      <div className="dd-modal" role="alertdialog" aria-modal="true" aria-labelledby="dd-modal-title">
        <h2 className="dd-modal__head" id="dd-modal-title">
          {title}
        </h2>
        {body && <div className="dd-modal__body">{body}</div>}
        <div className="dd-modal__foot">
          <button ref={cancelRef} type="button" className="dd-btn dd-btn--secondary" onClick={onCancel}>
            {cancelLabel}
          </button>
          <Button variant={danger ? 'danger' : 'primary'} onClick={onConfirm}>
            {confirmLabel}
          </Button>
        </div>
      </div>
    </div>
  );
}
