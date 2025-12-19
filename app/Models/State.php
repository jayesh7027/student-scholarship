<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\BaseModel;

class State extends BaseModel
{
    use HasFactory, SoftDeletes;
    protected $fillable = ['id','name', 'code', 'country_id', 'year'];

    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)
    
    public function country()
    {
        return $this->belongsTo(Country::class);
    }
}
