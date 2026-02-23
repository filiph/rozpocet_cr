# rozpocet_cr

## Running the project

Run your project using `jaspr serve`.

The development server will be available on `http://localhost:8080`.

## Building the project

Build your project using `jaspr build`.

The output will be located inside the `build/jaspr/` directory.

## Deploy

```shell
rm -fr build/
jaspr build
rm -fr ~/dev/fajfka.cz/clanky/rozpocet/*
cp -R build/jaspr/* ~/dev/fajfka.cz/clanky/rozpocet/
```
