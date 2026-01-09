

CREATE OR REPLACE EXTERNAL TABLE `forced-cancellation.bigdataquery_Forced_Cancellation.SVCINFO_raw`
(
  column_1 STRING,
  column_2 STRING,
  column_3 STRING,
  column_4 STRING,
  column_5 STRING,
  column_6 STRING,
  column_7 STRING,
  column_8 STRING,
  column_9 STRING,
  column_10 STRING,
  column_11 STRING,
  column_12 STRING,
  column_13 STRING,
  column_14 STRING,
  column_15 STRING,
  column_16 STRING,
  column_17 STRING,
  column_18 STRING,
  column_19 STRING,
  column_20 STRING,
  column_21 STRING,
  column_22 STRING,
  column_23 STRING,
  column_24 STRING,
  column_25 STRING,
  column_26 STRING,
  column_27 STRING,
  column_28 STRING,
  column_29 STRING,
  column_30 STRING,
  column_31 STRING,
  column_32 STRING,
  column_33 STRING,
  column_34 STRING,
  column_35 STRING,
  column_36 STRING,
  column_37 STRING,
  column_38 STRING,
  column_39 STRING,
  column_40 STRING,
  column_41 STRING,
  column_42 STRING,
  column_43 STRING,
  column_44 STRING,
  column_45 STRING,
  column_46 STRING,
  column_47 STRING,
  column_48 STRING,
  column_49 STRING,
  column_50 STRING,
  column_51 STRING,
  column_52 STRING,
  column_53 STRING,
  column_54 STRING,
  column_55 STRING,
  column_56 STRING,
  column_57 STRING,
  column_58 STRING,
  column_59 STRING,
  column_60 STRING,
  column_61 STRING,
  column_62 STRING,
  column_63 STRING,
  column_64 STRING,
  column_65 STRING,
  column_66 STRING,
  column_67 STRING,
  column_68 STRING,
  column_69 STRING,
  column_70 STRING,
  column_71 STRING,
  column_72 STRING,
  column_73 STRING,
  column_74 STRING,
  column_75 STRING,
  column_76 STRING,
  column_77 STRING,
  column_78 STRING,
  column_79 STRING,
  column_80 STRING,
  column_81 STRING,
  column_82 STRING,
  column_83 STRING,
  column_84 STRING,
  column_85 STRING,
  column_86 STRING,
  column_87 STRING,
  column_88 STRING,
  column_89 STRING,
  column_90 STRING,
  column_91 STRING,
  column_92 STRING,
  column_93 STRING,
  column_94 STRING,
  column_95 STRING,
  column_96 STRING,
  column_97 STRING,
  column_98 STRING,
  column_99 STRING,
  column_100 STRING,
  column_101 STRING,
  column_102 STRING,
  column_103 STRING,
  column_104 STRING,
  column_105 STRING,
  column_106 STRING,
  column_107 STRING,
  column_108 STRING,
  column_109 STRING,
  column_110 STRING,
  column_111 STRING,
  column_112 STRING,
  column_113 STRING,
  column_114 STRING,
  column_115 STRING,
  column_116 STRING,
  column_117 STRING,
  column_118 STRING,
  column_119 STRING,
  column_120 STRING,
  column_121 STRING,
  column_122 STRING,
  column_123 STRING,
  column_124 STRING
)
OPTIONS (
  format = 'CSV',
  uris = ['gs://ml-forced-cancellation_csv/utf8_41330_SP20180200_SVCINFO_T.csv'],
  allow_jagged_rows = TRUE,
  skip_leading_rows = 0  -- CSVの1行目がヘッダー行の場合はこの行を追加
);

CREATE OR REPLACE VIEW `bigdataquery_Forced_Cancellation.SVCINFO_cleaned` AS
SELECT
  RTRIM(column_1,  '　 ') AS `作成日時`,
  RTRIM(column_2,  '　 ') AS `更新日時`,
  RTRIM(column_3,  '　 ') AS `ブランドコード`,
  RTRIM(column_4,  '　 ') AS `ブランドコード名`,
  RTRIM(column_5,  '　 ') AS `パートナーコード`,
  RTRIM(column_6,  '　 ') AS `パートナー名`,
  RTRIM(column_7,  '　 ') AS `加入者コード`,
  RTRIM(column_8,  '　 ') AS `サービスコード`,
  RTRIM(column_9,  '　 ') AS `サービスID`,
  RTRIM(column_10, '　 ') AS `サービス種別`,
  RTRIM(column_11, '　 ') AS `サービス種別名`,
  RTRIM(column_12, '　 ') AS `サービスステータス`,
  RTRIM(column_13, '　 ') AS `サービスステータス名`,
  RTRIM(column_14, '　 ') AS `料金エリア`,
  RTRIM(column_15, '　 ') AS `料金エリア名`,
  RTRIM(column_16, '　 ') AS `解約理由`,
  RTRIM(column_17, '　 ') AS `解約理由名`,
  RTRIM(column_18, '　 ') AS `サービス開始年月日`,
  RTRIM(column_19, '　 ') AS `サービス終了年月日`,
  RTRIM(column_20, '　 ') AS `再点申請ステータス`,
  RTRIM(column_21, '　 ') AS `再点申請ステータス名`,
  RTRIM(column_22, '　 ') AS `再点申請連携通番`,
  RTRIM(column_23, '　 ') AS `スイッチング申請ステータス`,
  RTRIM(column_24, '　 ') AS `スイッチング申請ステータス名`,
  RTRIM(column_25, '　 ') AS `スイッチング申請連携通番`,
  RTRIM(column_26, '　 ') AS `ｱﾝﾍﾟｱ変更申請ステータス`,
  RTRIM(column_27, '　 ') AS `ｱﾝﾍﾟｱ変更申請ステータス名`,
  RTRIM(column_28, '　 ') AS `ｱﾝﾍﾟｱ変更申請連携通番`,
  RTRIM(column_29, '　 ') AS `廃止撤去申請ステータス`,
  RTRIM(column_30, '　 ') AS `廃止撤去申請ステータス名`,
  RTRIM(column_31, '　 ') AS `廃止撤去申請連携通番`,
  RTRIM(column_32, '　 ') AS `スイッチング廃止申請ステータス`,
  RTRIM(column_33, '　 ') AS `スイッチング廃止申請ステータス名`,
  RTRIM(column_34, '　 ') AS `スイッチング廃止申請連携通番`,
  RTRIM(column_35, '　 ') AS `対象年月`,
  RTRIM(column_36, '　 ') AS `月間最大需要電力`,
  RTRIM(column_37, '　 ') AS `月間電力量全量`,
  RTRIM(column_38, '　 ') AS `計器区分コード`,
  RTRIM(column_39, '　 ') AS `計器区分コード名`,
  RTRIM(column_40, '　 ') AS `計器識別番号`,
  RTRIM(column_41, '　 ') AS `乗率`,
  RTRIM(column_42, '　 ') AS `力率`,
  RTRIM(column_43, '　 ') AS `次回検針日`,
  RTRIM(column_44, '　 ') AS `前月指示数`,
  RTRIM(column_45, '　 ') AS `当月指示数`,
  RTRIM(column_46, '　 ') AS `超過金フラグ`,
  RTRIM(column_47, '　 ') AS `超過金フラグ名`,
  RTRIM(column_48, '　 ') AS `検針期間FROM`,
  RTRIM(column_49, '　 ') AS `検針期間TO`,
  RTRIM(column_50, '　 ') AS `電圧区分`,
  RTRIM(column_51, '　 ') AS `基礎検針日`,
  RTRIM(column_52, '　 ') AS `力測有効電力量前月指示数`,
  RTRIM(column_53, '　 ') AS `力測有効電力量当月指示数`,
  RTRIM(column_54, '　 ') AS `力測無効電力量前月指示数`,
  RTRIM(column_55, '　 ') AS `力測無効電力量当月指示数`,
  RTRIM(column_56, '　 ') AS `仕訳後_最大需要電力`,
  RTRIM(column_57, '　 ') AS `仕訳後_力測有効電力量`,
  RTRIM(column_58, '　 ') AS `最大電力発生日`,
  RTRIM(column_59, '　 ') AS `超過電力発生日`,
  RTRIM(column_60, '　 ') AS `需要家名_姓`,
  RTRIM(column_61, '　 ') AS `需要家名_名`,
  RTRIM(column_62, '　 ') AS `需要家名カナ_姓`,
  RTRIM(column_63, '　 ') AS `需要家名カナ_名`,
  RTRIM(column_64, '　 ') AS `需要家名２`,
  RTRIM(column_65, '　 ') AS `需要家電話番号1区分`,
  RTRIM(column_66, '　 ') AS `需要家電話番号1市外局番`,
  RTRIM(column_67, '　 ') AS `需要家電話番号1市内局番`,
  RTRIM(column_68, '　 ') AS `需要家電話番号1加入者番号`,
  RTRIM(column_69, '　 ') AS `需要家電話番号2区分`,
  RTRIM(column_70, '　 ') AS `需要家電話番号2市外局番`,
  RTRIM(column_71, '　 ') AS `需要家電話番号2市内局番`,
  RTRIM(column_72, '　 ') AS `需要家電話番号2加入者番号`,
  RTRIM(column_73, '　 ') AS `需要家郵便番号`,
  column_74             AS `需要家都道府県名`, -- 空白込み
  column_75             AS `需要家市区郡町村名`, -- 空白込み
  RTRIM(column_76, '　 ') AS `需要家住所`,
  RTRIM(column_77, '　 ') AS `需要家番地`,
  RTRIM(column_78, '　 ') AS `需要家建物名`,
  RTRIM(column_79, '　 ') AS `需要家業態`,
  RTRIM(column_80, '　 ') AS `需要家業態名`,
  RTRIM(column_81, '　 ') AS `高圧_特高契約電圧`,
  RTRIM(column_82, '　 ') AS `高圧_特高契約種別`,
  RTRIM(column_83, '　 ') AS `高圧_特高契約種別名`,
  RTRIM(column_84, '　 ') AS `高圧_特高部分供給有無`,
  RTRIM(column_85, '　 ') AS `高圧_特高部分供給有無名`,
  RTRIM(column_86, '　 ') AS `高圧_特高部分供給形態`,
  RTRIM(column_87, '　 ') AS `高圧_特高部分供給形態名`,
  RTRIM(column_88, '　 ') AS `高圧_特高部分供給カット部分`,
  RTRIM(column_89, '　 ') AS `送配電連携種別`,
  RTRIM(column_90, '　 ') AS `送配電連携状態`,
  RTRIM(column_91, '　 ') AS `送配電連携承認フラグ`,
  RTRIM(column_92, '　 ') AS `送配電連携承認日`,
  RTRIM(column_93, '　 ') AS `送配電連携登録日`,
  RTRIM(column_94, '　 ') AS `送配電連携完了日`,
  RTRIM(column_95, '　 ') AS `サービス情報付加情報項目1`,
  RTRIM(column_96, '　 ') AS `サービス情報付加情報項目2`,
  RTRIM(column_97, '　 ') AS `サービス情報付加情報項目3`,
  RTRIM(column_98, '　 ') AS `サービス情報付加情報項目4`,
  RTRIM(column_99, '　 ') AS `サービス情報付加情報項目5`,
  RTRIM(column_100,'　 ') AS `サービス情報付加情報項目6`,
  RTRIM(column_101,'　 ') AS `サービス情報付加情報項目7`,
  RTRIM(column_102,'　 ') AS `サービス情報付加情報項目8`,
  RTRIM(column_103,'　 ') AS `サービス情報付加情報項目9`,
  RTRIM(column_104,'　 ') AS `サービス情報付加情報項目10`,
  RTRIM(column_105,'　 ') AS `サービス情報付加情報項目11`,
  RTRIM(column_106,'　 ') AS `サービス情報付加情報項目12`,
  RTRIM(column_107,'　 ') AS `サービス情報付加情報項目13`,
  RTRIM(column_108,'　 ') AS `サービス情報付加情報項目14`,
  RTRIM(column_109,'　 ') AS `サービス情報付加情報項目15`,
  RTRIM(column_110,'　 ') AS `サービス情報付加情報項目16`,
  RTRIM(column_111,'　 ') AS `サービス情報付加情報項目17`,
  RTRIM(column_112,'　 ') AS `サービス情報付加情報項目18`,
  RTRIM(column_113,'　 ') AS `サービス情報付加情報項目19`,
  RTRIM(column_114,'　 ') AS `サービス情報付加情報項目20`,
  RTRIM(column_115,'　 ') AS `サービス情報付加情報項目21`,
  RTRIM(column_116,'　 ') AS `サービス情報付加情報項目22`,
  RTRIM(column_117,'　 ') AS `サービス情報付加情報項目23`,
  RTRIM(column_118,'　 ') AS `サービス情報付加情報項目24`,
  RTRIM(column_119,'　 ') AS `サービス情報付加情報項目25`,
  RTRIM(column_120,'　 ') AS `サービス情報付加情報項目26`,
  RTRIM(column_121,'　 ') AS `サービス情報付加情報項目27`,
  RTRIM(column_122,'　 ') AS `サービス情報付加情報項目28`,
  RTRIM(column_123,'　 ') AS `サービス情報付加情報項目29`,
  RTRIM(column_124,'　 ') AS `サービス情報付加情報項目30`
FROM
  `bigdataquery_Forced_Cancellation.SVCINFO_raw`;


CREATE OR REPLACE EXTERNAL TABLE `forced-cancellation.bigdataquery_Forced_Cancellation.CUSTOMER_PRODUCT_T_raw`
(
  column_1 STRING,
  column_2 STRING,
  column_3 STRING,
  column_4 STRING,
  column_5 STRING,
  column_6 STRING,
  column_7 STRING,
  column_8 STRING,
  column_9 STRING,
  column_10 STRING,
  column_11 STRING,
  column_12 STRING,
  column_13 STRING,
  column_14 STRING,
  column_15 STRING,
  column_16 STRING,
  column_17 STRING,
  column_18 STRING,
  column_19 STRING,
  column_20 STRING,
  column_21 STRING,
  column_22 STRING,
  column_23 STRING,
  column_24 STRING,
  column_25 STRING
)
OPTIONS(
  format = 'CSV',
  uris = ['gs://ml-forced-cancellation_csv/utf8_41330_SP20180200_CUSTOMER_PRODUCTS_T.csv'],
  allow_jagged_rows = TRUE,
  skip_leading_rows = 0
);

CREATE OR REPLACE VIEW `forced-cancellation.bigdataquery_Forced_Cancellation.CUSTOMER_PRODUCT_T_cleaned` AS
SELECT
  RTRIM(column_1,  '　 ') AS `作成日時`,
  RTRIM(column_2,  '　 ') AS `更新日時`,
  RTRIM(column_3,  '　 ') AS `ブランドコード`,
  RTRIM(column_4,  '　 ') AS `ブランドコード名`,
  RTRIM(column_5,  '　 ') AS `パートナーコード`,
  RTRIM(column_6,  '　 ') AS `パートナー名`,
  RTRIM(column_7,  '　 ') AS `通番`,
  RTRIM(column_8,  '　 ') AS `加入者コード`,
  RTRIM(column_9,  '　 ') AS `サービスコード`,
  RTRIM(column_10, '　 ') AS `プランID`,
  RTRIM(column_11, '　 ') AS `プロダクトID`,
  RTRIM(column_12, '　 ') AS `プラン種別`,
  RTRIM(column_13, '　 ') AS `プラン種別名`,
  RTRIM(column_14, '　 ') AS `課金開始年月日`,
  RTRIM(column_15, '　 ') AS `課金終了年月日`,
  RTRIM(column_16, '　 ') AS `変更要料金計算項目1`,
  RTRIM(column_17, '　 ') AS `変更要料金計算項目2`,
  RTRIM(column_18, '　 ') AS `変更要料金計算項目3`,
  RTRIM(column_19, '　 ') AS `変更要料金計算項目4`,
  RTRIM(column_20, '　 ') AS `変更要料金計算項目5`,
  RTRIM(column_21, '　 ') AS `変更否料金計算項目1`,
  RTRIM(column_22, '　 ') AS `変更否料金計算項目2`,
  RTRIM(column_23, '　 ') AS `変更否料金計算項目3`,
  RTRIM(column_24, '　 ') AS `変更否料金計算項目4`,
  RTRIM(column_25, '　 ') AS `変更否料金計算項目5`
FROM
  `bigdataquery_Forced_Cancellation.CUSTOMER_PRODUCT_T_raw`;

-- CREATE OR REPLACE EXTERNAL TABLE `bigdataquery-462405.newdataset_123.trf_raw`
-- (
--   column_1 STRING,
--   column_2 STRING
-- )
-- OPTIONS(
--   format = 'CSV',
--   uris = ['gs://sutoene_csv/タリフ.csv'],
--   allow_jagged_rows = TRUE,
--   skip_leading_rows = 1
-- );

-- CREATE OR REPLACE VIEW `bigdataquery-462405.newdataset_123.trf_cleaned` AS
-- SELECT
--   RTRIM(column_1, '　 ') AS column_1,
--   RTRIM(column_2, '　 ') AS column_2
-- FROM
--   `bigdataquery-462405.newdataset_123.trf_raw`;

CREATE OR REPLACE EXTERNAL TABLE `forced-cancellation.bigdataquery_Forced_Cancellation.CLAIMINFO_raw`
(
    column_1 STRING,
  column_2 STRING,
  column_3 STRING,
  column_4 STRING,
  column_5 STRING,
  column_6 STRING,
  column_7 STRING,
  column_8 STRING,
  column_9 STRING,
  column_10 STRING,
  column_11 STRING,
  column_12 STRING,
  column_13 STRING,
  column_14 STRING,
  column_15 STRING,
  column_16 STRING,
  column_17 STRING,
  column_18 STRING,
  column_19 STRING,
  column_20 STRING,
  column_21 STRING,
  column_22 STRING,
  column_23 STRING,
  column_24 STRING,
  column_25 STRING,
  column_26 STRING,
  column_27 STRING,
  column_28 STRING,
  column_29 STRING,
  column_30 STRING,
  column_31 STRING,
  column_32 STRING,
  column_33 STRING,
  column_34 STRING,
  column_35 STRING,
  column_36 STRING,
  column_37 STRING,
  column_38 STRING,
  column_39 STRING,
  column_40 STRING,
  column_41 STRING,
  column_42 STRING,
  column_43 STRING,
  column_44 STRING,
  column_45 STRING,
  column_46 STRING,
  column_47 STRING,
  column_48 STRING,
  column_49 STRING,
  column_50 STRING,
  column_51 STRING,
  column_52 STRING,
  column_53 STRING,
  column_54 STRING,
  column_55 STRING,
  column_56 STRING,
  column_57 STRING,
  column_58 STRING,
  column_59 STRING,
  column_60 STRING,
  column_61 STRING,
  column_62 STRING,
  column_63 STRING,
  column_64 STRING,
  column_65 STRING,
  column_66 STRING,
  column_67 STRING,
  column_68 STRING,
  column_69 STRING,
  column_70 STRING,
  column_71 STRING,
  column_72 STRING
)
OPTIONS(
  format = 'CSV',
  uris = ['gs://ml-forced-cancellation_csv/utf8_41330_SP20180200_CLAIMINFO_T.csv'],
  allow_jagged_rows = TRUE,
  skip_leading_rows = 0
);

CREATE OR REPLACE VIEW `forced-cancellation.bigdataquery_Forced_Cancellation.CLAIMINFO_T_cleaned`  AS
SELECT
  RTRIM(column_1,  '　 ') AS `作成日時`,
  RTRIM(column_2,  '　 ') AS `更新日時`,
  RTRIM(column_3,  '　 ') AS `ブランドコード`,
  RTRIM(column_4,  '　 ') AS `ブランドコード名`,
  RTRIM(column_5,  '　 ') AS `パートナーコード`,
  RTRIM(column_6,  '　 ') AS `パートナー名`,
  RTRIM(column_7,  '　 ') AS `請求先番号`,
  RTRIM(column_8,  '　 ') AS `個人_法人区分`,
  RTRIM(column_9,  '　 ') AS `個人_法人区分名`,
  RTRIM(column_10, '　 ') AS `支払方法`,
  RTRIM(column_11, '　 ') AS `支払方法名`,
  RTRIM(column_12, '　 ') AS `連絡先区分`,
  RTRIM(column_13, '　 ') AS `連絡先区分名`,
  RTRIM(column_14, '　 ') AS `会社名`,
  RTRIM(column_15, '　 ') AS `カナ会社名`,
  column_16              AS `氏名_姓`,           
  RTRIM(column_17, '　 ') AS `氏名_名`,
  RTRIM(column_18, '　 ') AS `カナ氏名_姓`,
  RTRIM(column_19, '　 ') AS `カナ氏名_名`,
  RTRIM(column_20, '　 ') AS `電話番号１区分`,
  RTRIM(column_21, '　 ') AS `電話番号１区分名`,
  RTRIM(column_22, '　 ') AS `電話番号１市外局番`,
  RTRIM(column_23, '　 ') AS `電話番号１市内局番`,
  RTRIM(column_24, '　 ') AS `電話番号１加入者番号`,
  RTRIM(column_25, '　 ') AS `電話番号２区分`,
  RTRIM(column_26, '　 ') AS `電話番号２区分名`,
  RTRIM(column_27, '　 ') AS `電話番号２市外局番`,
  RTRIM(column_28, '　 ') AS `電話番号２市内局番`,
  RTRIM(column_29, '　 ') AS `電話番号２加入者番号`,
  RTRIM(column_30, '　 ') AS `郵便番号`,
  RTRIM(column_31, '　 ') AS `都道府県名`,
  column_32              AS `市区郡町村名`,        -- そのまま
  column_33              AS `住所`,                -- そのまま
  RTRIM(column_34, '　 ') AS `番地`,
  RTRIM(column_35, '　 ') AS `建物名`,
  RTRIM(column_36, '　 ') AS `Ｅメール`,
  RTRIM(column_37, '　 ') AS `請求送付先メール送付可否`,
  RTRIM(column_38, '　 ') AS `請求送付先メール送付可否名`,
  RTRIM(column_39, '　 ') AS `請求添付PDF可否`,
  RTRIM(column_40, '　 ') AS `請求添付PDF可否名`,
  RTRIM(column_41, '　 ') AS `電気使用量添付可否`,
  RTRIM(column_42, '　 ') AS `電気使用量添付可否名`,
  RTRIM(column_43, '　 ') AS `請求情報_付加項目1`,
  RTRIM(column_44, '　 ') AS `請求情報_付加項目2`,
  RTRIM(column_45, '　 ') AS `請求情報_付加項目3`,
  RTRIM(column_46, '　 ') AS `請求情報_付加項目4`,
  RTRIM(column_47, '　 ') AS `請求情報_付加項目5`,
  RTRIM(column_48, '　 ') AS `請求情報_付加項目6`,
  RTRIM(column_49, '　 ') AS `請求情報_付加項目7`,
  RTRIM(column_50, '　 ') AS `請求情報_付加項目8`,
  RTRIM(column_51, '　 ') AS `請求情報_付加項目9`,
  RTRIM(column_52, '　 ') AS `請求情報_付加項目10`,
  RTRIM(column_53, '　 ') AS `請求情報_付加項目11`,
  RTRIM(column_54, '　 ') AS `請求情報_付加項目12`,
  RTRIM(column_55, '　 ') AS `請求情報_付加項目13`,
  RTRIM(column_56, '　 ') AS `請求情報_付加項目14`,
  RTRIM(column_57, '　 ') AS `請求情報_付加項目15`,
  RTRIM(column_58, '　 ') AS `請求情報_付加項目16`,
  RTRIM(column_59, '　 ') AS `請求情報_付加項目17`,
  RTRIM(column_60, '　 ') AS `請求情報_付加項目18`,
  RTRIM(column_61, '　 ') AS `請求情報_付加項目19`,
  RTRIM(column_62, '　 ') AS `請求情報_付加項目20`,
  RTRIM(column_63, '　 ') AS `請求情報_付加項目21`,
  RTRIM(column_64, '　 ') AS `請求情報_付加項目22`,
  RTRIM(column_65, '　 ') AS `請求情報_付加項目23`,
  RTRIM(column_66, '　 ') AS `請求情報_付加項目24`,
  RTRIM(column_67, '　 ') AS `請求情報_付加項目25`,
  RTRIM(column_68, '　 ') AS `請求情報_付加項目26`,
  RTRIM(column_69, '　 ') AS `請求情報_付加項目27`,
  RTRIM(column_70, '　 ') AS `請求情報_付加項目28`,
  RTRIM(column_71, '　 ') AS `請求情報_付加項目29`,
  RTRIM(column_72, '　 ') AS `請求情報_付加項目30`
FROM
  `bigdataquery_Forced_Cancellation.CLAIMINFO_raw`;

CREATE OR REPLACE EXTERNAL TABLE `forced-cancellation.bigdataquery_Forced_Cancellation.CUSTOMER_T_raw`
(
  column_1 STRING,
  column_2 STRING,
  column_3 STRING,
  column_4 STRING,
  column_5 STRING,
  column_6 STRING,
  column_7 STRING,
  column_8 STRING,
  column_9 STRING,
  column_10 STRING,
  column_11 STRING,
  column_12 STRING,
  column_13 STRING,
  column_14 STRING,
  column_15 STRING,
  column_16 STRING,
  column_17 STRING,
  column_18 STRING,
  column_19 STRING,
  column_20 STRING,
  column_21 STRING,
  column_22 STRING,
  column_23 STRING,
  column_24 STRING,
  column_25 STRING,
  column_26 STRING,
  column_27 STRING,
  column_28 STRING,
  column_29 STRING,
  column_30 STRING,
  column_31 STRING,
  column_32 STRING,
  column_33 STRING,
  column_34 STRING,
  column_35 STRING,
  column_36 STRING,
  column_37 STRING,
  column_38 STRING,
  column_39 STRING,
  column_40 STRING,
  column_41 STRING,
  column_42 STRING,
  column_43 STRING,
  column_44 STRING,
  column_45 STRING,
  column_46 STRING,
  column_47 STRING,
  column_48 STRING,
  column_49 STRING,
  column_50 STRING,
  column_51 STRING,
  column_52 STRING,
  column_53 STRING,
  column_54 STRING,
  column_55 STRING,
  column_56 STRING,
  column_57 STRING,
  column_58 STRING,
  column_59 STRING,
  column_60 STRING,
  column_61 STRING,
  column_62 STRING,
  column_63 STRING,
  column_64 STRING,
  column_65 STRING,
  column_66 STRING,
  column_67 STRING,
  column_68 STRING,
  column_69 STRING,
  column_70 STRING,
  column_71 STRING,
  column_72 STRING,
  column_73 STRING,
  column_74 STRING,
  column_75 STRING,
  column_76 STRING,
  column_77 STRING,
  column_78 STRING,
  column_79 STRING,
  column_80 STRING,
  column_81 STRING,
  column_82 STRING,
  column_83 STRING,
  column_84 STRING,
  column_85 STRING,
  column_86 STRING,
  column_87 STRING,
  column_88 STRING,
  column_89 STRING,
  column_90 STRING,
  column_91 STRING,
  column_92 STRING,
  column_93 STRING,
  column_94 STRING,
  column_95 STRING,
  column_96 STRING,
  column_97 STRING,
  column_98 STRING,
  column_99 STRING,
  column_100 STRING,
  column_101 STRING,
  column_102 STRING,
  column_103 STRING,
  column_104 STRING
)
OPTIONS(
  format = 'CSV',
  uris = ['gs://ml-forced-cancellation_csv/utf8_41330_SP20180200_CUSTOMER_T.csv'],
  allow_jagged_rows = TRUE,
  skip_leading_rows = 0
);

CREATE OR REPLACE VIEW `forced-cancellation.bigdataquery_Forced_Cancellation.CUSTOMER_T_cleaned` AS
SELECT
  RTRIM(column_1,  '　 ') AS `作成日時`,
  RTRIM(column_2,  '　 ') AS `更新日時`,
  RTRIM(column_3,  '　 ') AS `ブランドコード`,
  RTRIM(column_4,  '　 ') AS `ブランドコード名`,
  RTRIM(column_5,  '　 ') AS `パートナーコード`,
  RTRIM(column_6,  '　 ') AS `パートナー名`,
  RTRIM(column_7,  '　 ') AS `加入者コード`,
  RTRIM(column_8,  '　 ') AS `申込年月日`,
  RTRIM(column_9,  '　 ') AS `個人_法人区分`,
  RTRIM(column_10, '　 ') AS `個人_法人区分名`,
  RTRIM(column_11, '　 ') AS `請求先番号`,
  RTRIM(column_12, '　 ') AS `初回請求先番号`,
  RTRIM(column_13, '　 ') AS `加入者開始年月日`,
  RTRIM(column_14, '　 ') AS `加入者終了年月日`,
  RTRIM(column_15, '　 ') AS `取扱店コード`,
  RTRIM(column_16, '　 ') AS `取扱店名`,
  RTRIM(column_17, '　 ') AS `契約者ランク`,
  RTRIM(column_18, '　 ') AS `契約者ランク名`,
  RTRIM(column_19, '　 ') AS `申込区分`,
  RTRIM(column_20, '　 ') AS `申込区分名`,
  RTRIM(column_21, '　 ') AS `アクセスコード1`,
  RTRIM(column_22, '　 ') AS `アクセスコード2`,
  RTRIM(column_23, '　 ') AS `アクセスコード3`,
  RTRIM(column_24, '　 ') AS `アクセスコード4`,
  RTRIM(column_25, '　 ') AS `アクセスコード5`,
  RTRIM(column_26, '　 ') AS `最新利用期間FROM`,
  RTRIM(column_27, '　 ') AS `最新利用期間TO`,
  RTRIM(column_28, '　 ') AS `次回検針日`,
  RTRIM(column_29, '　 ') AS `連絡先区分`,
  RTRIM(column_30, '　 ') AS `連絡先区分名`,
  RTRIM(column_31, '　 ') AS `会社名`,
  RTRIM(column_32, '　 ') AS `カナ会社名`,
  RTRIM(column_33, '　 ') AS `氏名_姓`,
  RTRIM(column_34, '　 ') AS `氏名_名`,
  RTRIM(column_35, '　 ') AS `カナ氏名_姓`,
  RTRIM(column_36, '　 ') AS `カナ氏名_名`,
  RTRIM(column_37, '　 ') AS `電話番号１区分`,
  RTRIM(column_38, '　 ') AS `電話番号１区分名`,
  RTRIM(column_39, '　 ') AS `電話番号１市外局番`,
  RTRIM(column_40, '　 ') AS `電話番号１市内局番`,
  RTRIM(column_41, '　 ') AS `電話番号１加入者番号`,
  RTRIM(column_42, '　 ') AS `電話番号２区分`,
  RTRIM(column_43, '　 ') AS `電話番号２区分名`,
  RTRIM(column_44, '　 ') AS `電話番号２市外局番`,
  RTRIM(column_45, '　 ') AS `電話番号２市内局番`,
  RTRIM(column_46, '　 ') AS `電話番号２加入者番号`,
  RTRIM(column_47, '　 ') AS `生年月日`,
  RTRIM(column_48, '　 ') AS `性別`,
  RTRIM(column_49, '　 ') AS `性別名`,
  RTRIM(column_50, '　 ') AS `郵便番号`,
  RTRIM(column_51, '　 ') AS `都道府県名`,
  RTRIM(column_52, '　 ') AS `市区郡町村名`,
  RTRIM(column_53, '　 ') AS `住所`,
  RTRIM(column_54, '　 ') AS `番地`,
  RTRIM(column_55, '　 ') AS `建物名`,
  RTRIM(column_56, '　 ') AS `Ｅメール`,
  RTRIM(column_57, '　 ') AS `契約メール送付可否確認フラグ`,
  RTRIM(column_58, '　 ') AS `契約メール送付可否確認フラグ名`,
  RTRIM(column_59, '　 ') AS `メール送付可否確認フラグ`,
  RTRIM(column_60, '　 ') AS `メール送付可否確認フラグ名`,
  RTRIM(column_61, '　 ') AS `本人確認書類`,
  RTRIM(column_62, '　 ') AS `本人確認書類名`,
  RTRIM(column_63, '　 ') AS `本人確認状況`,
  RTRIM(column_64, '　 ') AS `本人確認状況名`,
  RTRIM(column_65, '　 ') AS `本人確認書類番号`,
  RTRIM(column_66, '　 ') AS `需要者情報変更申請ステータス`,
  RTRIM(column_67, '　 ') AS `需要者情報変更申請ステータス名`,
  RTRIM(column_68, '　 ') AS `需要者情報変更申請通番`,
  RTRIM(column_69, '　 ') AS `住居区分`,
  RTRIM(column_70, '　 ') AS `住居区分名`,
  RTRIM(column_71, '　 ') AS `家族構成`,
  RTRIM(column_72, '　 ') AS `家族構成名`,
  RTRIM(column_73, '　 ') AS `業態`,
  RTRIM(column_74, '　 ') AS `業態名`,
  RTRIM(column_75, '　 ') AS `顧客情報_付加情報項目1`,
  RTRIM(column_76, '　 ') AS `顧客情報_付加情報項目2`,
  RTRIM(column_77, '　 ') AS `顧客情報_付加情報項目3`,
  RTRIM(column_78, '　 ') AS `顧客情報_付加情報項目4`,
  RTRIM(column_79, '　 ') AS `顧客情報_付加情報項目5`,
  RTRIM(column_80, '　 ') AS `顧客情報_付加情報項目6`,
  RTRIM(column_81, '　 ') AS `顧客情報_付加情報項目7`,
  RTRIM(column_82, '　 ') AS `顧客情報_付加情報項目8`,
  RTRIM(column_83, '　 ') AS `顧客情報_付加情報項目9`,
  RTRIM(column_84, '　 ') AS `顧客情報_付加情報項目10`,
  RTRIM(column_85, '　 ') AS `顧客情報_付加情報項目11`,
  RTRIM(column_86, '　 ') AS `顧客情報_付加情報項目12`,
  RTRIM(column_87, '　 ') AS `顧客情報_付加情報項目13`,
  RTRIM(column_88, '　 ') AS `顧客情報_付加情報項目14`,
  RTRIM(column_89, '　 ') AS `顧客情報_付加情報項目15`,
  RTRIM(column_90, '　 ') AS `顧客情報_付加情報項目16`,
  RTRIM(column_91, '　 ') AS `顧客情報_付加情報項目17`,
  RTRIM(column_92, '　 ') AS `顧客情報_付加情報項目18`,
  RTRIM(column_93, '　 ') AS `顧客情報_付加情報項目19`,
  RTRIM(column_94, '　 ') AS `顧客情報_付加情報項目20`,
  RTRIM(column_95, '　 ') AS `顧客情報_付加情報項目21`,
  RTRIM(column_96, '　 ') AS `顧客情報_付加情報項目22`,
  RTRIM(column_97, '　 ') AS `顧客情報_付加情報項目23`,
  RTRIM(column_98, '　 ') AS `顧客情報_付加情報項目24`,
  RTRIM(column_99, '　 ') AS `顧客情報_付加情報項目25`,
  RTRIM(column_100,'　 ') AS `顧客情報_付加情報項目26`,
  RTRIM(column_101,'　 ') AS `顧客情報_付加情報項目27`,
  RTRIM(column_102,'　 ') AS `顧客情報_付加情報項目28`,
  RTRIM(column_103,'　 ') AS `顧客情報_付加情報項目29`,
  RTRIM(column_104,'　 ') AS `顧客情報_付加情報項目30`
FROM
  `bigdataquery_Forced_Cancellation.CUSTOMER_T_raw`;

  -- 会員ID / 会員名(=代理店名) のマスタ
CREATE OR REPLACE EXTERNAL TABLE
  `forced-cancellation.bigdataquery_Forced_Cancellation.PARTNER_raw`
(
  column_1 STRING,  -- 会員ID
  column_2 STRING   -- 会員名（＝代理店名として利用）
)
OPTIONS (
  format = 'CSV',
  uris = ['gs://ml-forced-cancellation_csv/utf8_partner.csv'],
  allow_jagged_rows = TRUE,
  skip_leading_rows = 1  -- 1行目がヘッダー「会員ID,会員名」のため
);

CREATE OR REPLACE VIEW
  `forced-cancellation.bigdataquery_Forced_Cancellation.PARTNER_cleaned` AS
SELECT
  RTRIM(column_1, '　 ') AS `会員ID`,
  RTRIM(column_2, '　 ') AS `代理店名`
FROM
  `forced-cancellation.bigdataquery_Forced_Cancellation.PARTNER_raw`;



  CREATE OR REPLACE EXTERNAL TABLE
  `forced-cancellation.bigdataquery_Forced_Cancellation.PLAN_MASTER_raw`
(
  column_1 STRING,  -- プラン名
  column_2 STRING,  -- パートナーコード
  column_3 STRING   -- プロダクトID
)
OPTIONS (
  format = 'CSV',
  uris = ['gs://ml-forced-cancellation_csv/utf8_plan_master_full.csv'],
  allow_jagged_rows = TRUE,
  skip_leading_rows = 1  -- 1行目が「プラン名,パートナーコード,プロダクトID」のヘッダーなら 1
);


CREATE OR REPLACE VIEW
  `forced-cancellation.bigdataquery_Forced_Cancellation.PLAN_MASTER_cleaned` AS
SELECT
  RTRIM(column_1, '　 ') AS `プラン名`,
  RTRIM(column_2, '　 ') AS `パートナーコード`,
  RTRIM(column_3, '　 ') AS `プロダクトID`
FROM
  `bigdataquery_Forced_Cancellation.PLAN_MASTER_raw`;


-- yyyymmdd → yyyy/MM/dd（既存のまま）
CREATE TEMP FUNCTION FormatDateToSlash(s STRING) AS (
  IF(REGEXP_CONTAINS(s, r'^\d{8}$'),
     FORMAT_DATE('%Y/%m/%d', PARSE_DATE('%Y%m%d', s)),
     s)
);

-- 生年月日(yyyymmdd)と基準日(as_of)から年齢(満年齢)を算出
CREATE TEMP FUNCTION CalcAgeAtDate(birth_yyyymmdd STRING, as_of DATE) AS (
  CASE
    WHEN REGEXP_CONTAINS(birth_yyyymmdd, r'^\d{8}$') THEN
      (
        DATE_DIFF(
          as_of,
          PARSE_DATE('%Y%m%d', birth_yyyymmdd),
          YEAR
        )
        - CASE
            WHEN FORMAT_DATE('%m%d', as_of)
                 < FORMAT_DATE('%m%d', PARSE_DATE('%Y%m%d', birth_yyyymmdd))
            THEN 1
            ELSE 0
          END
      )
    ELSE
      NULL
  END
);

-- 最終テーブル（base_min_SP）
CREATE OR REPLACE TABLE `bigdataquery_Forced_Cancellation.base_min_SP` AS
WITH cp_latest AS (
  SELECT
    `サービスコード`   AS svc_code,
    `プランID`         AS plan_id,
    `プロダクトID`     AS product_id,
    `課金開始年月日`   AS plan_begin,
    `課金終了年月日`   AS plan_end,
    ROW_NUMBER() OVER (
      PARTITION BY `サービスコード`
      ORDER BY
        CASE
          WHEN SAFE_CAST(`課金開始年月日` AS INT64)
               <= SAFE_CAST(FORMAT_DATE('%Y%m%d', CURRENT_DATE('Asia/Tokyo')) AS INT64)
           AND SAFE_CAST(`課金終了年月日` AS INT64)
               >= SAFE_CAST(FORMAT_DATE('%Y%m%d', CURRENT_DATE('Asia/Tokyo')) AS INT64)
          THEN 1 ELSE 2 END,
        CASE WHEN `課金終了年月日` = '99991231' THEN 2 ELSE 1 END,
        SAFE_CAST(`課金開始年月日` AS INT64) DESC
    ) AS rn
  FROM `bigdataquery_Forced_Cancellation.CUSTOMER_PRODUCT_T_cleaned`
  WHERE `プラン種別` = '10'
),
svc_core AS (
  SELECT
    s.*,
    TRIM(CONCAT(IFNULL(s.`需要家名_姓`, ''), IFNULL(s.`需要家名_名`, ''))) AS name_key,
    REGEXP_CONTAINS(IFNULL(s.`サービス情報付加情報項目8`, ''), r'再点既存') AS is_reten_kizon
  FROM `bigdataquery_Forced_Cancellation.SVCINFO_cleaned` s
),
svc_with_flags AS (
  SELECT
    sc.*,
    REGEXP_CONTAINS(sc.name_key, r'[ァ-ヶｦ-ﾟー]')       AS name_has_katakana,
    REGEXP_CONTAINS(sc.name_key, r'[一-龥々〆ヵヶ]')     AS name_has_kanji,
    REGEXP_CONTAINS(sc.name_key, r'[ぁ-ん]')             AS name_has_hiragana,
    REGEXP_CONTAINS(sc.name_key, r'[A-Za-zＡ-Ｚａ-ｚ]')   AS name_has_latin,
    (REGEXP_CONTAINS(sc.name_key, r'[ァ-ヶｦ-ﾟー]')
     AND NOT REGEXP_CONTAINS(sc.name_key, r'[一-龥々〆ヵヶぁ-んA-Za-zＡ-Ｚａ-ｚ]')) AS name_kana_only,
    (COALESCE(sc.`解約理由名`, '') = '任意解約'
      OR COALESCE(sc.`サービスステータス名`, '') = '任意解約') AS is_voluntary_cancel
  FROM svc_core sc
),
svc_with_dates AS (
  SELECT
    swf.*,
    SAFE.PARSE_DATE('%Y%m%d', swf.`サービス開始年月日`) AS start_date,
    SAFE.PARSE_DATE('%Y%m%d', NULLIF(swf.`サービス終了年月日`, '99991231')) AS end_date
  FROM svc_with_flags swf
),
svc_with_durations AS (
  SELECT
    swd.*,
    CASE
      WHEN start_date IS NOT NULL AND end_date IS NOT NULL AND end_date >= start_date
        THEN DATE_DIFF(end_date, start_date, DAY)
    END AS duration_days,
    CASE
      WHEN start_date IS NOT NULL AND end_date IS NOT NULL AND end_date >= start_date
        THEN DATE_DIFF(end_date, start_date, MONTH)
    END AS duration_months
  FROM svc_with_dates swd
),
exclude_names AS (
  SELECT DISTINCT name_key
  FROM svc_with_flags
  WHERE is_reten_kizon = TRUE
    AND name_key IS NOT NULL AND name_key != ''
)

SELECT
  -- 1) 名前
  s.name_key AS `名前`,

  -- 2) 住所
  TRIM(CONCAT(
      IFNULL(s.`需要家都道府県名`, ''),
      IFNULL(s.`需要家市区郡町村名`, ''),
      IFNULL(s.`需要家住所`, ''),
      CASE WHEN s.`需要家番地`   IS NULL OR s.`需要家番地`   = '' THEN '' ELSE '　' END, IFNULL(s.`需要家番地`, ''),
      CASE WHEN s.`需要家建物名` IS NULL OR s.`需要家建物名` = '' THEN '' ELSE '　' END, IFNULL(s.`需要家建物名`, '')
  )) AS `住所`,

  -- 3) アクセスコード
  c.`アクセスコード1` AS `アクセスコード1`,
  c.`アクセスコード4` AS `アクセスコード4`,

  -- 4) 年齢（契約中：2025-12-01 / 解約者：解約日）
  CalcAgeAtDate(
    c.`生年月日`,
    CASE
      WHEN s.end_date IS NOT NULL
        THEN s.end_date
      ELSE DATE '2025-12-01'
    END
  ) AS `年齢`,

  -- 5) パートナーコード / 代理店名
  s.`パートナーコード` AS `パートナーコード`,
  pt.`代理店名`        AS `代理店名`,

  -- 6) プランID / プロダクトID / プラン名
  cp.plan_id    AS `プランID`,
  cp.product_id AS `プロダクトID`,
  pm.`プラン名` AS `プラン名`,

  -- 7) 電話番号
  CONCAT(IFNULL(s.`需要家電話番号1市外局番`, ''),
         IFNULL(s.`需要家電話番号1市内局番`, ''),
         IFNULL(s.`需要家電話番号1加入者番号`, '')) AS `電話番号`,

  -- 8) メアド / 付加情報（ガス）
  c.`Ｅメール` AS `メアド`,
  c.`顧客情報_付加情報項目2` AS `顧客情報_付加情報項目2`,

  -- 9) C番号 / サービスコード / サービスID / エリアフラグ
  s.`加入者コード` AS `C番号`,
  s.`サービスコード` AS `サービスコード`,
  s.`サービスID`     AS `サービスID`,
  CASE SUBSTR(s.`サービスID`, 1, 2)
    WHEN '01' THEN '北海道'
    WHEN '02' THEN '東北'
    WHEN '03' THEN '東京'
    WHEN '04' THEN '中部'
    WHEN '05' THEN '北陸'
    WHEN '06' THEN '関西'
    WHEN '07' THEN '中国'
    WHEN '08' THEN '四国'
    WHEN '09' THEN '九州'
    ELSE NULL
  END AS `エリアフラグ`,

  -- 10) 供給開始・終了（表示用）
  FormatDateToSlash(s.`サービス開始年月日`) AS `供給開始日`,
  FormatDateToSlash(s.`サービス終了年月日`) AS `供給終了日`,

  -- 11) プランステータス
  s.`サービスステータス名` AS `プランステータス`,

  -- 12) 支払い方法
  COALESCE(NULLIF(cl.`支払方法名`, ''), cl.`支払方法`) AS `支払い方法`,

  -- 13) 参考（除外判定に使用済み）
  s.`サービス情報付加情報項目8` AS `サービス情報付加情報項目8`,

  -- 14) 名前_カタカナフラグ（個人のみ評価／法人はNULL）
  CASE
    WHEN COALESCE(c.`個人_法人区分名`, '') = '個人'
      THEN CAST(COALESCE(s.name_has_katakana, FALSE) AS INT64)
    ELSE NULL
  END AS `名前_カタカナフラグ`,

  -- 15) 外国籍推定フラグ（個人のみ）
  CASE
    WHEN COALESCE(c.`個人_法人区分名`, '') != '個人' THEN NULL
    WHEN COALESCE(s.name_kana_only, FALSE) OR COALESCE(s.name_has_latin, FALSE) THEN 1
    ELSE 0
  END AS `外国籍推定フラグ`,

  -- 16) 任意解約_供給期間_日数
  CASE
    WHEN s.is_voluntary_cancel THEN s.duration_days
    ELSE NULL
  END AS `任意解約_供給期間_日数`,

  -- 17) 任意解約_供給期間_年数
  CASE
    WHEN s.is_voluntary_cancel AND s.duration_months IS NOT NULL
      THEN ROUND(CAST(s.duration_months AS NUMERIC) / 12, 2)
    ELSE NULL
  END AS `任意解約_供給期間_年数`,

  -- 18) 任意解約_供給期間_年数ラベル
  CASE
    WHEN s.is_voluntary_cancel AND s.duration_months IS NOT NULL THEN
      CASE
        WHEN s.duration_months < 12  THEN 1
        WHEN s.duration_months < 24  THEN 2
        WHEN s.duration_months < 36  THEN 3
        ELSE 4
      END
    ELSE NULL
  END AS `任意解約_供給期間_年数ラベル`


FROM svc_with_durations AS s
LEFT JOIN `bigdataquery_Forced_Cancellation.CUSTOMER_T_cleaned`   AS c
       ON s.`加入者コード` = c.`加入者コード`
LEFT JOIN `bigdataquery_Forced_Cancellation.CLAIMINFO_T_cleaned`  AS cl
       ON c.`請求先番号` = cl.`請求先番号`
LEFT JOIN (SELECT svc_code, plan_id, product_id
           FROM cp_latest
           WHERE rn = 1) AS cp
       ON s.`サービスコード` = cp.svc_code
LEFT JOIN `bigdataquery_Forced_Cancellation.PLAN_MASTER_cleaned` AS pm
       ON s.`パートナーコード` = pm.`パートナーコード`
      AND cp.product_id       = pm.`プロダクトID`
-- ★ ここで会員IDと紐付けて代理店名を取得
LEFT JOIN `forced-cancellation.bigdataquery_Forced_Cancellation.PARTNER_cleaned` AS pt
       ON c.`顧客情報_付加情報項目1` = pt.`会員ID`
LEFT JOIN exclude_names ex
       ON s.name_key = ex.name_key
WHERE
  s.is_reten_kizon = FALSE
  AND ex.name_key IS NULL
  AND COALESCE(c.`アクセスコード1`, '') != 'HBD0430-leopa'
  AND s.`サービス種別名` = '低圧'
  AND COALESCE(c.`個人_法人区分名`, '') = '個人';
