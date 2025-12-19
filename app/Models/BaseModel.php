<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Hash;
use App\Helpers\AppHelper;

class BaseModel extends Model
{
    /**
     * The attributes that are mass assignable.
     *
     * @var array
     */
    protected static function booted()
    {
        parent::booted();

        static::creating(function ($model) {
            if (property_exists($model, 'disableAutoYear') && $model->disableAutoYear) {
                return; // Skip auto logic
            }

            if (in_array('year', $model->fillable) && empty($model->year)) {
                $model->year = AppHelper::getCurrentYear();
            }

            if (in_array('password', $model->fillable)) {
                if (!empty($model->password) && !Hash::needsRehash($model->password)) {
                    $model->password = Hash::make($model->password);
                }
            }
            if (in_array('id', $model->fillable) && empty($model->id)) {
                if (empty($model->id)) {
                    $model->id = AppHelper::generateUuid(); // Generate UUID if not set
                }
            }
        });
    }

}
