<?php

//Write code here to define the Setting model based on the 2025_08_06_105024_create_settings_table without tab press direct run
namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Models\BaseModel;

class Setting extends BaseModel
{
    use HasFactory;

    protected $disableAuto = true;
    
    protected $fillable = [
        'id',
        'site_name', 
        'site_email', 
        'site_phone', 
        'address', 
        'logo', 
        'favicon', 
        'year'
    ];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)

    // Additional methods or relationships can be defined here if needed
}
