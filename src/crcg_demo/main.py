"""The main entry point into the application."""

import logging

logger = logging.getLogger(__name__)


def main() -> None:
    """Print message to user."""
    print("Hello World CRCG Demo!")
    logger.info("main() is working properly.")


if __name__ == "__main__":
    main()
