FROM python:3.12-slim
WORKDIR /app
COPY logsum.py .
RUN useradd appuser && mkdir /out && chown appuser /out
USER appuser
ENTRYPOINT ["python", "logsum.py"]
