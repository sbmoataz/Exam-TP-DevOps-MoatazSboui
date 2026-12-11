FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# TODO 1 : Copier uniquement le fichier .csproj de l'API dans src/LibraryApi/
COPY  src/LibraryApi/LibraryApi.csproj


# TODO 2 : Compléter avec la commande qui installe/restaure les dépendances 
RUN dotnet publishsrc/LibraryApi/LibraryApi.csproj

RUN dotnet dotnet publish src/<ApiFolder> -c Release -o /app

FROM mcr.microsoft.com/dotnet/aspnet:10.0 
WORKDIR /app

# TODO 3 : Exposer le port d'écoute interne par défaut (8080)
....................

COPY --from=build /app .
EXPOSE 8080  
ENTRYPOINT ["dotnet", "<ApiFolder>.dll"]
