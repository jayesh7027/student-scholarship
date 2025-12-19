<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('settings', function (Blueprint $table) {
            
            $table->uuid('id')->primary();
            $table->string('site_name')->unique();
            $table->string('site_email')->nullable();
            $table->string('site_phone')->nullable();
            $table->string('address')->nullable();
            $table->string('logo')->nullable();
            $table->string('favicon')->nullable();  
            // $table->string('address')->nullable();
            // $table->string('phone')->nullable();
            // $table->string('email')->nullable();
            // // $table->string('social_links')->nullable(); // JSON or text field for social media
            // // $table->string('timezone')->default('UTC');
            // // $table->string('currency')->default('USD');
            // // $table->string('language')->default('en');
            // // $table->boolean('maintenance_mode')->default(false);
            // // $table->text('maintenance_message')->nullable();
            // // $table->boolean('registration_enabled')->default(true);
            // // $table->boolean('email_verification_required')->default(true);
            // // $table->boolean('two_factor_authentication_enabled')->default(false);
            // // $table->boolean('password_reset_enabled')->default(true);
            // // $table->boolean('terms_and_conditions_required')->default(true);
            // // $table->boolean('privacy_policy_required')->default(true);
            // // $table->boolean('cookie_consent_required')->default(true);  
            $table->year('year')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('settings');
    }
};
