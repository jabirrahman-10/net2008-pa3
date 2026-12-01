FROM python:3.12-slim
WORKDIR /app
COPY logsum.py .
RUN useradd --uid 10001 --no-create-home appuser \
 && mkdir /out && chown appuser:appuser /out
USER appuser
ENTRYPOINT ["python", "logsum.py"]
