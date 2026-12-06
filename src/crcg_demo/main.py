"""The main entry point into the application."""

import logging

logger = logging.getLogger(__name__)


def main():
    """Print message to user."""
    print("Hello World CRCG Demo!")
    logger.info("main() working properly")


if __name__ == "__main__":
    main()
