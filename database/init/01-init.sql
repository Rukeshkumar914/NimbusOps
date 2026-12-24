CREATE TABLE IF NOT EXISTS public.deployment_history (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    image_tag VARCHAR(255) NOT NULL,
    environment VARCHAR(50) NOT NULL,
    status VARCHAR(30) NOT NULL,
    deployed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_deployment_history_deployed_at
ON public.deployment_history (deployed_at DESC);
