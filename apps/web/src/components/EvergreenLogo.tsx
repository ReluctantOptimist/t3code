// Dalton: Evergreen logo in place of the T3 wordmark. Dark copy has white text for dark mode.
/* oxlint-disable t3code/no-untranslated-copy -- product wordmark */
import logoUrl from "../assets/evergreen-logo.png";
import logoDarkUrl from "../assets/evergreen-logo-dark.png";
import { cn } from "../lib/utils";

export function EvergreenLogo({
  className,
  onDark = false,
}: {
  readonly className?: string;
  readonly onDark?: boolean;
}) {
  if (onDark) return <img src={logoDarkUrl} alt="Evergreen" className={className} />;
  return (
    <>
      <img src={logoUrl} alt="Evergreen" className={cn("dark:hidden", className)} />
      <img src={logoDarkUrl} alt="Evergreen" className={cn("hidden dark:block", className)} />
    </>
  );
}
