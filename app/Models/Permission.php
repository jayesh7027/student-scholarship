<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Models\BaseModel;

class Permission extends BaseModel
{
    use HasFactory;
    protected $fillable = ['id','role_id', 'menu_ids', 'year'];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)

    public function role()
    {
        return $this->belongsTo(Role::class);
    }

    // Get menu IDs as array
    public function getMenuIdsAttribute($value)
    {
        return json_decode($value, true) ?? [];
    }
}
