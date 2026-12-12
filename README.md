# Meld Thread Pool

A configurable PHP thread pool powered by [`ext-parallel`](https://www.php.net/parallel).

## Requirements

- PHP 8.5 or newer
- A PHP build with Zend Thread Safety (ZTS) enabled
- [`ext-parallel`](https://www.php.net/parallel) 1.2 or newer

`ext-parallel` is a PHP extension, not a PHP library installed through Composer. The PHP runtime must support ZTS.

## Development

This repository includes a Docker based development environment. Docker is used for development only; applications using the library do not need Docker.

### Start the environment

From the repository root, run:

```sh
docker compose up --build
```

Compose stays attached to the terminal and displays container output. Open a second terminal in the repository directory and enter the PHP container:

```sh
docker compose exec php bash
```

The repository is mounted inside the container at `/workspace`.

### Validate the Composer configuration

Inside the container, run:

```sh
composer validate
```

### Stop the environment

Press `Ctrl+C` in the terminal running `docker compose up`, or run the following from another terminal in the repository directory:

```sh
docker compose down
```

## License

Meld Thread Pool is licensed under the [MIT License](LICENSE).
