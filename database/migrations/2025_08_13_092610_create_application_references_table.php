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
        Schema::create('application_references', function (Blueprint $table) {
            $table->uuid('id')->primary();
            $table->uuid('application_id')->nullable();
            $table->string('ref_fullname',100)->nullable();
            $table->string('ref_institution',100)->nullable();
            $table->string('ref_designation',50)->nullable();
            $table->string('ref_email',100)->nullable();
            $table->string('ref_phone_number',15)->nullable();
            $table->text('ref_address')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('application_references');
    }
};
