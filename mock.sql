insert into categories (name) values ('Milliy taomlar'), ('Yevropa taomlari'), ('Turk taomlari');

insert into types (name) values ('Quyuq ovqatlar'), ('Suyuq ovqatlar'), ('Ichimliklar'), ('Shirinliklar'), ('Salatlar');

insert into type_register(category_id, type_id) values (1, 1), (1, 2), (1, 3), (1, 5);

insert into type_register(category_id, type_id) values (2, 4);
insert into type_register(category_id, type_id) values (3, 3);
insert into type_register(category_id, type_id) values (3, 4);


select
	t.name
from
	type_register as r
natural join types as t
where
	r.category_id = 1
;
