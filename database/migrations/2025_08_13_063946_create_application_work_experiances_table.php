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
        Schema::create('application_work_experiences', function (Blueprint $table) {
            $table->uuid('id')->primary();
            $table->uuid('application_id')->nullable();
            $table->string('exp_organization',100)->nullable();
            $table->date('exp_start_date')->nullable();
            $table->date('exp_end_date')->nullable();
            $table->string('exp_designation',100)->nullable();
            $table->text('exp_achievements_desc')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('application_work_experiences');
    }
};
