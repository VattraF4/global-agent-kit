# Profile: Laravel / PHP

Use when the framework is Laravel. Keep only lines that match the project.

- Read `database/migrations/` before writing columns or relations. `$fillable` does not prove a column exists.
- Locking: `DB::transaction(fn () => Model::whereKey($id)->lockForUpdate()->first())`.
- Listeners are auto-discovered in Laravel 11+. Do not add manual registration. Check with `php artisan event:list`.
- Post-commit listeners/jobs: `ShouldHandleEventsAfterCommit` (events), `afterCommit` (jobs).
- Use FormRequests for validation and policies/gates for authorization. Controllers call a service.
- Migrations must run on every supported driver. Guard `MODIFY COLUMN`/`AFTER` behind `DB::getDriverName()`.
- Tests: `RefreshDatabase` replays every migration, so a filtered run is slow. Batch edits first.

```text
php -l <file>
php artisan test --filter=<Name>
php artisan route:list --path=<segment>
php artisan event:list
php artisan migrate:status
php artisan migrate --pretend
```
