# Veri Modeli Taslağı

TWM için ilk veri modeli en az 18 koleksiyon içerir:

1. `users`
2. `roles`
3. `user_roles`
4. `cities`
5. `regions`
6. `routes`
7. `route_stops`
8. `transport_types`
9. `landmarks`
10. `tasks`
11. `user_tasks`
12. `badges`
13. `user_badges`
14. `point_transactions`
15. `weather_snapshots`
16. `music_playlists`
17. `notifications`
18. `reviews`
19. `favorites`
20. `region_unlocks`

## Temel ilişkiler

- Bir şehir birçok bölge içerir.
- Bir bölge birçok rota, durak, görev ve gezilecek yer içerir.
- Bir rota birçok duraktan oluşur.
- Kullanıcıların görev, rozet, favori, puan ve bölge açma kayıtları kullanıcıya bağlıdır.
- Roller kullanıcıya `user_roles` üzerinden atanır.
