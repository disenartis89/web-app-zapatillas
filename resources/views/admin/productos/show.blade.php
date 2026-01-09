@extends('adminlte::page')

@section('content')
<div class="container">
    <h1>Detalle del Producto</h1>

    <p><strong>ID:</strong> {{ $producto->id }}</p>
    <p><strong>Nombre:</strong> {{ $producto->nombre }}</p>
    <p><strong>Descripción:</strong> {{ $producto->descripcion }}</p>
    <p><strong>Precio:</strong> {{ number_format($producto->precio, 2) }} €</p>
    <p><strong>Stock:</strong> 
        @if ($producto->stock > 0)
            {{ $producto->stock }}
        @else
            <span class="text-danger">Sin stock</span>
        @endif
    </p>

    @if ($producto->imagen)
    <img src="{{ asset('storage/productos/' . $producto->imagen) }}" alt="{{ $producto->nombre }}" width="150">
@endif

    <a href="{{ route('admin.productos.index') }}" class="btn btn-secondary mt-3">Volver al listado</a>
</div>
@endsection
