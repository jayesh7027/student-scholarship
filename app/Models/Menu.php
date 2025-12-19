<?php
//please  write menu model using laravel eloquent based on migration file 2025_08_05_064435_create_menus_table
namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Models\BaseModel;

class Menu extends BaseModel
{
    use HasFactory;
    protected $fillable = [
        'id','parent_id', 'name', 'display_name', 'url', 'display_order', 'css_class', 'year'
    ];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)

    public function parent()
    {
        return $this->belongsTo(Menu::class, 'parent_id');
    }

    public function children()
    {
        return $this->hasMany(Menu::class, 'parent_id');
    }
}
