@extends('adminlte::page')

@section('title', 'Productos')

@section('content_header')
    <h1>Productos disponibles</h1>
@stop

@section('content')
    @if (session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif

    <div class="row">
        @forelse ($productos as $producto)
            <div class="col-md-4 mb-4">
                <div class="card h-100">
                    @if ($producto->imagen)
                        <img src="{{ asset('storage/productos/' . $producto->imagen) }}" class="card-img-top" alt="{{ $producto->nombre }}">
                    @endif
                    <div class="card-body d-flex flex-column">
                        <h5 class="card-title">{{ $producto->nombre }}</h5>
                        <p class="card-text">Precio: €{{ number_format($producto->precio, 2) }}</p>

                        @if($producto->stock > 0)
                            <form action="{{ route('carrito.agregar') }}" method="POST" class="mt-auto">
                                @csrf
                                <input type="hidden" name="producto_id" value="{{ $producto->id }}">
                                <input type="number" name="cantidad" value="1" min="1" max="{{ $producto->stock }}" class="form-control mb-2" style="width:100px;">
                                <button type="submit" class="btn btn-primary w-100">Agregar al carrito</button>
                            </form>
                        @else
                            <span class="text-danger">Sin stock</span>
                        @endif
                    </div>
                </div>
            </div>
        @empty
            <p>No hay productos disponibles.</p>
        @endforelse
    </div>

    {{ $productos->links() }}
@stop
