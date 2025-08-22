#pull a base image wich gives all requried tools and libraries
FROM openjdk:17-jdk-alpine

# create a folder where the app code will be stored
WORKDIR /app 

#copy the source code from your host machine to your container
COPY src/Main.java /app/Main.java

#compile the application code
RUN javac Main.java

#run the application
CMD ["java","Main"] 
