
USE `ragnarok`;

-- Preservar configuração atual de integridade
SET @old_fk_checks = @@FOREIGN_KEY_CHECKS;
SET FOREIGN_KEY_CHECKS = 0;

-- Variáveis das contas (sem apagar as contas)
TRUNCATE TABLE `acc_reg_num`;
TRUNCATE TABLE `acc_reg_str`;
TRUNCATE TABLE `global_acc_reg_num`;
TRUNCATE TABLE `global_acc_reg_str`;

-- Inventários e armazenamentos
TRUNCATE TABLE `inventory`;
TRUNCATE TABLE `cart_inventory`;
TRUNCATE TABLE `storage`;
TRUNCATE TABLE `guild_storage`;
TRUNCATE TABLE `guild_storage_log`;

-- Habilidades, conquistas e progressão
TRUNCATE TABLE `skill`;
TRUNCATE TABLE `skillcooldown`;
TRUNCATE TABLE `hotkey`;
TRUNCATE TABLE `quest`;
TRUNCATE TABLE `achievement`;
TRUNCATE TABLE `char_reg_num`;
TRUNCATE TABLE `char_reg_str`;
TRUNCATE TABLE `sc_data`;
TRUNCATE TABLE `bonus_script`;

-- Pets, homunculos, mercenarios e elementais
TRUNCATE TABLE `pet`;
TRUNCATE TABLE `homunculus`;
TRUNCATE TABLE `skill_homunculus`;
TRUNCATE TABLE `skillcooldown_homunculus`;
TRUNCATE TABLE `mercenary`;
TRUNCATE TABLE `mercenary_owner`;
TRUNCATE TABLE `skillcooldown_mercenary`;
TRUNCATE TABLE `elemental`;

-- Guildas
TRUNCATE TABLE `guild_alliance`;
TRUNCATE TABLE `guild_castle`;
TRUNCATE TABLE `guild_expulsion`;
TRUNCATE TABLE `guild_member`;
TRUNCATE TABLE `guild_position`;
TRUNCATE TABLE `guild_skill`;
TRUNCATE TABLE `guild`;

-- Grupos e relacionamentos
TRUNCATE TABLE `party`;
TRUNCATE TABLE `party_bookings`;
TRUNCATE TABLE `friends`;

-- Correio e leiloes
TRUNCATE TABLE `mail_attachments`;
TRUNCATE TABLE `mail`;
TRUNCATE TABLE `auction`;

-- Lojas e comercio dos jogadores
TRUNCATE TABLE `buyingstore_items`;
TRUNCATE TABLE `buyingstores`;
TRUNCATE TABLE `vending_items`;
TRUNCATE TABLE `vendings`;

-- Outros dados dos personagens
TRUNCATE TABLE `memo`;
TRUNCATE TABLE `charlog`;

-- Apagar todos os personagens
TRUNCATE TABLE `char`;

-- Restaurar o ID inicial padrao do rAthena
ALTER TABLE `char` AUTO_INCREMENT = 150000;

-- Restaurar configuracao de integridade
SET FOREIGN_KEY_CHECKS = @old_fk_checks;

-- Conferencia final
SELECT
    (SELECT COUNT(*) FROM `login`) AS contas_preservadas,
    (SELECT COUNT(*) FROM `char`) AS personagens_restantes,
    (SELECT COUNT(*) FROM `inventory`) AS itens_restantes,
    (SELECT COUNT(*) FROM `storage`) AS itens_kafra_restantes;
