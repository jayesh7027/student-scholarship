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
        Schema::create('subjects', function (Blueprint $table) {
            $table->uuid('id')->primary();
            $table->string('name')->nullable();
            $table->string('display_name')->nullable();
            $table->integer('display_order')->nullable();
            $table->integer('percentage_cutoff')->nullable();
            $table->string('cgpa_cutoff')->nullable();
            $table->string('gpa_cutoff')->nullable();
            $table->enum('type', ['Imperial', 'Excluded', 'Normal'])->default('Normal');
            $table->year('year')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('subjects');
    }
};
