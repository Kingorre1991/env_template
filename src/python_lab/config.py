from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    # App configuration
    app_name: str = "python_lab"
    debug: bool = False
    log_level: str = "INFO"

    model_config = SettingsConfigDict(
        env_prefix="APP_",  # all variables with APP_*
        env_file=".env",  # Read from local file .dev
        case_sensitive=False,
        extra="ignore",  # ignore unknown variables
    )


# Creating new configuration instance
settings = Settings()
