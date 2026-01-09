<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Zapatillas Store</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    {{-- Bootstrap CDN --}}
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

{{-- HERO --}}
<div class="container-fluid bg-dark text-white vh-100 d-flex align-items-center">
    <div class="container text-center">
        <h1 class="display-4 fw-bold">Zapatillas Store 👟</h1>
        <p class="lead mt-3">
            Las mejores zapatillas al mejor precio
        </p>

        <div class="mt-4">
            <a href="{{ route('login') }}" class="btn btn-primary btn-lg me-2">
                Iniciar sesión
            </a>

            <a href="{{ route('register') }}" class="btn btn-outline-light btn-lg">
                Crear cuenta
            </a>
        </div>
    </div>
</div>

</body>
</html>
