<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\RoleController;
use App\Http\Controllers\CountryController;
use App\Http\Controllers\EmailTemplateController;
use App\Http\Controllers\StateController;
use App\Http\Controllers\UniversityController;
use App\Http\Controllers\CriteriaController;
use App\Http\Controllers\PermissionController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\FormController;
use App\Http\Controllers\ApplicationController;
use App\Http\Controllers\SubjectController;
use App\Http\Controllers\MenuController;
use Illuminate\Support\Facades\Route;

Route::post('/login', [AuthController::class, 'login']);
Route::post('/register', [AuthController::class, 'register']);
Route::post('/forgot-password', [AuthController::class, 'forgotPassword']);
Route::post('/reset-password', [AuthController::class, 'resetPassword']);
//use resource route for roles all 
Route::apiResource('roles', RoleController::class);

//add RoleController routes with sanctum authentication
Route::middleware('auth:sanctum')->group(function () {

    Route::post('/change-password', [UserController::class, 'changePassword']);
    Route::post('/logout', [UserController::class, 'logout']);
    Route::get('/profile', [UserController::class, 'profile']);
    Route::post('/profile', [UserController::class, 'updateProfile']);
    //save signature
    Route::post('/signature', [UserController::class, 'saveSignature']);
    //userlist
    Route::get('/users', [UserController::class, 'index']);
    //get user by id
    Route::get('/users/{id}', [UserController::class, 'show']);

    //use resource route for countries all
    Route::apiResource('countries', CountryController::class);
    //use resource route for states all
    Route::apiResource('states', StateController::class);
    //use resource route for universities all
    Route::apiResource('universities', UniversityController::class);
    //use resource route for email templates all
    Route::apiResource('templates', EmailTemplateController::class);
    //use resource route for criteria all
    Route::apiResource('criteria', CriteriaController::class);
    //use resource route for permissions all
    Route::apiResource('permissions', PermissionController::class);
    //use resource route for the subject all
    Route::apiResource('subjects', SubjectController::class);
    //use resource route for roles all 
    Route::apiResource('roles', RoleController::class); 
    //use resource route for the menus all
    Route::apiResource('menus', MenuController::class);

    Route::get('/forms', [FormController::class, 'index']);
    Route::get('/forms/rules', [FormController::class, 'showFieldRules']);
    //update form field rules
    Route::post('/forms/rules/update/{id}', [FormController::class, 'updateFieldRules']);
    //get form field identifiers dropdown
    Route::get('/forms/identifiers', [FormController::class, 'getIdentifierDropdown']);

    Route::post('/applications/create', [ApplicationController::class, 'store']);
    Route::get('/applications', [ApplicationController::class, 'index']);
    Route::get('/applications/status', [ApplicationController::class, 'status']);
    Route::get('/applications/view/{id}', [ApplicationController::class, 'show']);
    Route::post('/applications/update/{id}', [ApplicationController::class, 'update']);
    Route::delete('/applications/delete/{id}', [ApplicationController::class, 'destroy']);
    
    Route::get('/applications/role-wise-stats', [ApplicationController::class, 'roleWiseUserStats']);

    //get application buttons
    Route::get('/applications/buttons', [ApplicationController::class, 'getApplicationButtons']);
    //get application comments list
    Route::get('/applications/comment-list/{id}', [ApplicationController::class, 'commentList']);
    //save application comment
    Route::post('/applications/comment', [ApplicationController::class, 'saveComment']);
    Route::get('/applications/comment/{id}', [ApplicationController::class, 'getComment']);
    //update application comment
    Route::put('/applications/comment/{id}', [ApplicationController::class, 'updateComment']);
    //delete application comment
    Route::delete('/applications/comment/{id}', [ApplicationController::class, 'deleteComment']);
    //notification flag toggle
    Route::post('/applications/notification-flag/{id}', [ApplicationController::class, 'toggleNotificationFlag']);



});
