# Allowed origins: Swagger editor + local frontend + any extra ones from the
# CORS_ORIGINS env var (comma-separated), e.g. the deployed frontend.
cors_origins = [
  "https://editor.swagger.io",
  "http://localhost:5173",
  "http://localhost:5174",
  "http://localhost:5175",
  "https://practica3-4lw9.onrender.com"
] + ENV.fetch("CORS_ORIGINS", "").split(",").map(&:strip).reject(&:empty?)

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins(*cors_origins)

    resource "/api/*",
             headers: %w[Accept Content-Type X-API-KEY],
             methods: %i[get post put delete options],
             max_age: 600
  end
end