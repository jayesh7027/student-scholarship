<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\BaseModel;

class Country extends BaseModel
{
    use HasFactory, SoftDeletes;
    protected $fillable = [
        'id','name', 'code', 'icon_class', 'currency', 'monthly_allowance', 'travel_allowance', 'funds', 'year'
    ];
    public $incrementing = false; // Disable auto-increment
    protected $keyType = 'string'; // Tell Laravel the key is a string (UUID)
    
    public function states()
    {
        return $this->hasMany(State::class);
    }

    public function universities()
    {
        return $this->hasMany(University::class);
    }
}
