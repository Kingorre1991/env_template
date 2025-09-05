from typing import Optional

import typer
from rich import print

from .config import settings
from .logging_config import setup_logging

app = typer.Typer(help="Basic CLI app structure with Typer, Pydantic, and Logging")


@app.callback()
def main(
    verbose: bool = typer.Option(False, "--verbose", "-v", help="Logs (DEBUG)"),
) -> None:
    # Set up logging based on verbosity or configuration
    level = "DEBUG" if verbose or settings.debug else settings.log_level
    setup_logging(level=level)


@app.command("hello")
def hello(name: Optional[str] = typer.Argument(None, help="Name to greet")) -> None:
    user = name or "world"
    print(f"[bold green]{settings.app_name}[/] says: Hello, {user}!")


if __name__ == "__main__":
    app()  # """Main entry point."""
