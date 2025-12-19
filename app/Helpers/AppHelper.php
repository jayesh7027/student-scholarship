<?php
namespace App\Helpers;

use App\Models\Setting;

class AppHelper
{
    /**
     * Get the current year from settings or default to the current date's year.
     *
     * @return string
     */
    public static function getCurrentYear()
    {
        return Setting::first()?->year ?? date('Y');
    }

    /**
     * Generate a new UUID for primary keys.
     *
     * @return string
     */        
    public static function generateUuid()
    {
        return (string) \Illuminate\Support\Str::uuid();
    }
}