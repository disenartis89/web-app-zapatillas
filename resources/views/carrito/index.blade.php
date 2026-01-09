@extends('adminlte::page')

@section('title', 'Carrito')

@section('content_header')
    <h1>Tu Carrito</h1>
@stop

@section('content')
<table class="table table-striped table-bordered">
    <thead>
        <tr>
            <th>Imagen</th>
            <th>Producto</th>
            <th>Cantidad</th>
            <th>Precio Unitario</th>
            <th>Subtotal</th>
        </tr>
    </thead>
    <tbody>
        @foreach($productos as $producto)
            <tr>
                <td>
    <img src="{{ asset('storage/productos/' . $producto->imagen) }}" alt="{{ $producto->nombre }}" width="150">
                </td>
                <td>{{ $producto->nombre }}</td>
                <td>{{ $producto->pivot->cantidad }}</td>
                <td>{{ number_format($producto->precio, 2) }} €</td>
                <td>{{ number_format($producto->precio * $producto->pivot->cantidad, 2) }} €</td>
            <td>
                        {{-- BOTÓN ELIMINAR --}}
                        <form action="{{ route('carrito.eliminar', $producto->id) }}" method="POST">
                            @csrf
                            @method('DELETE')
                            <button class="btn btn-danger btn-sm">
                                Eliminar
                            </button>
                        </form>
                    </td>
            </tr>
        @endforeach
    </tbody>
</table>

<h3>Total: {{ number_format($carrito->total(), 2) }} €</h3>

@if($productos->count() > 0)
    <form action="{{ route('pedido.checkout') }}" method="POST">
        @csrf
        <button type="submit" class="btn btn-success">Confirmar Compra</button>
    </form>
@endif

@stop

