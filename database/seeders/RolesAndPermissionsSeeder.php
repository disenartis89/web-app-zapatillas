<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Role;
use Spatie\Permission\Models\Permission;
use App\Models\User;

class RolesAndPermissionsSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // PERMISOS
        Permission::firstOrCreate(['name' => 'ver productos', 'guard_name' => 'web']);
        Permission::firstOrCreate(['name' => 'gestionar productos', 'guard_name' => 'web']);
        Permission::firstOrCreate(['name' => 'gestionar usuarios', 'guard_name' => 'web']);

        // ROLES
        $admin = Role::firstOrCreate(['name' => 'admin', 'guard_name' => 'web']);
        $user  = Role::firstOrCreate(['name' => 'user', 'guard_name' => 'web']);

        // ASIGNAR PERMISOS A ROLES
        $admin->syncPermissions([
            'ver productos',
            'gestionar productos',
            'gestionar usuarios',
        ]);

        $user->syncPermissions([
            'ver productos',
        ]);

        // ASIGNAR ROL ADMIN AL USUARIO 1
        $adminUser = User::find(1);
        if ($adminUser && !$adminUser->hasRole('admin')) {
            $adminUser->assignRole('admin');
        }
    }
}
