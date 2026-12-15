FROM rust:1.89

RUN apt-get update -y && apt-get install -y nano curl wget libhdf5-serial-dev libnetcdff-dev netcdf-bin

COPY api /app
WORKDIR /app
# --bin api: build ONLY the API server. The crate's other binary,
# seed_test_db, drops and reseeds collections for integration tests —
# the read-only Mongo user already defangs it, but there's no reason
# to ship it in the production image at all.
RUN cargo build --release --bin api
CMD ["/app/target/release/api"]

#RUN chown -R 1000660000 /app
#CMD bash run.sh
