#1 base image (os)

FROM eclipse-temurin:17-jdk-alpine 



#2 working dirctory for the /app toh yaha /app ek container ka folder hai jb container run hoga toh voh vaha hye ga

WORKDIR /app

#3 copy the code from the host to the container (working dir)

COPY src/Main.java /app/Main.java

COPY quotes.txt quotes.txt 

#4 now we need to install the libraries or compile the code 

RUN javac Main.java

#5 toh humhe pta chla ke yeh app sirf port 8000 pr he run krte hia toh hum he EXPOSE use krna hoga

EXPOSE 8000


#6 toh ab humhe serve krna hia kyo ke run command se sirf container ready hai pura app chlane ke liye but continosly run
# krne ke liye CMD or ENTERPOINT use krna pdta hai jo end me cotinously container run krta rehta ahi 

CMD ["java","Main"]

#toh docker file se image build krne ke commdn 
# docker build -t humhare image ka naam:aur uska tag ka naam 

#eg. docker build -t java-quotes:latest path of Dockerfile agr usi me hai toh .

# toh isme docker image toh baan gye ab image to container babani hai uske command
# docker run -d -p 8000:8000 --name container_ka_naam name_of_the_image:version_or_tag

#eg: docker run -d -p 8000:8000 --name quotes-app-java java-quotes:latest



 
