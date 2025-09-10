FROM swift:5.9
WORKDIR /app
COPY . /app
RUN swift build --configuration release
EXPOSE 8080
CMD [".build/release/Server"] 
