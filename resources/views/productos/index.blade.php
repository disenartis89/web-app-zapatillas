@extends('adminlte::page')

@section('content')
<div class="container">
    <h1 class="mb-4">Productos disponibles</h1>

    @if (session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif

    <div class="row">
        @forelse ($productos as $producto)
            <div class="col-md-4 mb-4">
                <div class="card h-100">
                    @if ($producto->imagen)
                        <img src="{{ asset('storage/productos/' . $producto->imagen) }}"
                             class="card-img-top"
                             alt="{{ $producto->nombre }}">
                    @endif

                    <div class="card-body d-flex flex-column">
                        <h5>{{ $producto->nombre }}</h5>
                        <p>€{{ number_format($producto->precio, 2) }}</p>

                        <form action="{{ route('carrito.agregar') }}" method="POST" class="mt-auto">
                            @csrf
                            <input type="hidden" name="producto_id" value="{{ $producto->id }}">
                            <label for="cantidad_{{ $producto->id }}">Cantidad:</label>
                            <input type="number"
                                   name="cantidad"
                                   id="cantidad_{{ $producto->id }}"
                                   value="1"
                                   min="1"
                                   required
                                   max="{{ $producto->stock }}"
                                   class="form-control mb-2">

                            <button class="btn btn-primary w-100">
                                Agregar al carrito
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        @empty
            <p>No hay productos disponibles</p>
        @endforelse
    </div>

    <!-- Aquí añadimos los botones de paginación -->
    <div class="d-flex justify-content-center mt-4">
        {{ $productos->links('pagination::bootstrap-4') }}
    </div>
</div>
@endsection
