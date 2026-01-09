@extends('adminlte::page')

@section('title', 'Tienda de Zapatillas')

@section('content_header')
    <h1 class="text-center my-4">Bienvenido a la Tienda de Zapatillas</h1>
@stop

@section('content')
    <div class="row">
        @foreach($productos as $producto)
            <div class="col-md-4 mb-4">
                <div class="card h-100 shadow-sm">
                    <img src="{{ asset('storage/' . $producto->imagen) }}" class="card-img-top" alt="{{ $producto->nombre }}">
                    <div class="card-body d-flex flex-column">
                        <h5 class="card-title">{{ $producto->nombre }}</h5>
                        <p class="card-text">Precio: <strong>{{ $producto->precio }} €</strong></p>
                        <a href="{{ route('producto.detalle', $producto->id) }}" class="btn btn-primary mt-auto">Ver detalles</a>
                    </div>
                </div>
            </div>
        @endforeach
    </div>
@stop
