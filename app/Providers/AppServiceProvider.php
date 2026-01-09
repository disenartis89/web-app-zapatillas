<?php

namespace App\Providers;

use Illuminate\Support\Facades\Gate;
use Illuminate\Support\ServiceProvider;
use Illuminate\Pagination\Paginator;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        Paginator::useBootstrap();

        // Definir gate para admin
        Gate::define('isAdmin', function ($user) {
        return $user->role === 'admin';
    });
    // Definir gate para usuario normal
        Gate::define('isUser', function ($user) {
        return $user->role === 'user';
    });    
}
}
