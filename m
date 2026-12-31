Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798700245;
	b=tr/Asi0Grq5RtpYrkeiWzJj8xLpNbDQkGBwZhlBSy7MW0J+QjVS9rycAmnAuHOZhu+0y
	 zhU7RFHDEi5udlTnHjUL2seBrRqh8db6iVHsZ8PE1Zvp4gL0YYFmph/qGVhOYJ77+Fqrv
	 0WCoLSErp49CQkxLGdG45F3ODRWACobyQvyyZMrGFWBvNyXI022S9amO35H8DLjD/LJzU
	 Xy0y/kjbdE/HRfbij6qVx75oruvSL3AXSRY3tqA/Lhh69eUJXIVNWDM0Y5XpM8sS8psc8
	 owsYJnw5gaUfgHxKgYI4pStvKJ/w0oz7Z7kio4lbvucgU9PVAoJO5GAk1kHQr/lgppQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700245;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MKuvdGEsJAHrRqPTc12QPKWpMplTXyiiIujb6yPN9T0=;
	b=0t6x92OBT56y4IQe9jPq5TAD9BP3AWAYVqAo+5p+Z06SNBTpiznO2T19AYBT70eisy2p
	 oSFIDG5jdutlkW1soM7EKafQWy8g+3DBdMWV0aZs8iF+SmQawVbS7bvqJeDfTnDnJpyGS
	 0oJnMC6cbu/62fQB0748wKEp1jt58B78RCgB1IbO0TjYavv2xVVkdJ3ZJFjYWBXZbEgrK
	 JYk87d9i/eMrf4G0wXlBwv79emVQoZgO/UcElfSa2ym3jHEPue9vRLvame3gur0C06x9D
	 0s1PmJwuCQdeA2YSk0clMFCDHwR4uwvBfuTa1kknTPbgKOXAd7F1zj1bG+a0wK/nZ1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atlr-engineering.com;
	spf=pass smtp.mailfrom=atlr-engineering.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.130
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023130.outbound.protection.outlook.com [52.101.83.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883FE606A31F;
	Thu, 31 Dec 2026 06:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 883FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=atlr-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atlr-engineering.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oB/9S/02vv3ru4cS+Npz0ZvS/Q3tH73XYL7Jt7eknV2PTKK5S0GpdYV6kVIGATD33pPqjpkK5JGiLWQ1cjQA7Ez6enG30guh1vqztq3Lw3MqWS36+DcP15oSfvowjzkz2intTwxXFRAjqh7zntDw8MOjjlDX+u6j6raog4GnIzZzkH9825aglYaydzq1ffsJoTOGgEOLFKj/YYQS1UyWnJ5ehj2dOg/b7hWVzNm5gw4ca9UgKP6uJz7LrzUX4T1cXOOHPX+DZNKWuEwrTWLfiRXoUFkp/jQrVlozfMP3oGX/XK6No7xGz2Trp3J9Acik05z/j37QNioPhXhV5PCpWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MKuvdGEsJAHrRqPTc12QPKWpMplTXyiiIujb6yPN9T0=;
 b=iIw2ceHUIDPrEVsAFy71sZHU62s1l/+yXEoUc0DMvzteSCvKKn9oGH9PurZ5+b81EJ2TI7Ju4pHepvmDv33Us3BgYNq8Qz+faddQvyEXZJMTnA0lKkJGQ8oKvMoDnb7JJXXvJc00GBJtirrvc/qd8j712AIJVXqYDBydWSGBNXMFxyOJDske035wJ1L33oOYPuwSGogRwGGB3PdGU3UK91AGINtQ5oD9o4dzak//Txz6EzQuH0z38sYEKQuyZhhbTUn/hsWcwftPeUKmcKh9mwue8dSmvbiQyoz7lRFAGRNKy65LIc02X8/68Mi3OllpdIxcNs6YEWhfXjnnRvhwcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=atlr-engineering.com; dmarc=pass action=none
 header.from=atlr-engineering.com; dkim=pass header.d=atlr-engineering.com;
 arc=none
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com (2603:10a6:800:1b1::24)
 by MA9PR06MB533930.eurprd06.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 06:57:20 +0000
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704]) by VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704%5]) with mapi id 15.21.0755.013; Thu, 31 Dec 2026
 06:57:19 +0000
From: Alexandre Rapaille <arapaille@atlr-engineering.com>
To: Olivier Pinard <olivierpinard92@gmail.com>
CC: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Stephan Gerhold <stephan@gerhold.net>, "linux-remoteproc@vger.kernel.org"
	<linux-remoteproc@vger.kernel.org>, "linux-arm-msm@vger.kernel.org"
	<linux-arm-msm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
Thread-Topic: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
Thread-Index: AQHdltbtCrLAD8ekD0W0xGS1SlNX7bdyiHCAgAACU6CAACL1gIADcbcAgACa3Ro=
Date: Thu, 31 Dec 2026 06:57:19 +0000
Message-ID:
 <VE1PR06MB70860622E0F44FCE258A62BB852FA@VE1PR06MB7086.eurprd06.prod.outlook.com>
References:
 <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
 <VE1PR06MB708658D90F034935AFA0D7718522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
 <15fc574c-88a6-4c92-8cb2-d0af74887d93@gmail.com>
 <dfad45d1-32be-49da-b7b5-1148a8f59971@gmail.com>
In-Reply-To: <dfad45d1-32be-49da-b7b5-1148a8f59971@gmail.com>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=atlr-engineering.com;
x-ms-traffictypediagnostic: VE1PR06MB7086:EE_|MA9PR06MB533930:EE_
x-ms-publictraffictype: Email
client-request-id: 02c5202e-66b7-4693-a885-ca11f9f59a80
request-id: 789e92e3-f542-41c2-ab53-08df670b5014
x-ms-office365-filtering-correlation-id: 789e92e3-f542-41c2-ab53-08df670b5014
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|10070799003|376014|261223233116899003|366016|22082099003|18002099003|38070700021|10067099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 LXsYJ+ol1JyCDN8XoUUSVPg0nCbhAc2jYtTSZNmszzfHEuWgQtnJjwLtzj8/xav8mMSHba0eErW7qxMJ1B+wOOeUeTnwETkfNJT7R3URxwvtdJimQwB85yIKIBFuWEtx3goRX/HRybuijwJcBx85T0wSby6aMbkOXK2wdTGfchgqZFP8CiY5xB4KJG3Ecl4H4rpXVFOWDdOVmW0dCHTCdSZSiasQXB90tE0rRyvaUJalqhjaUs5xAjFfGdzRvM0CyWOIN+UqhHU3IgIzBrKSGZGb+tzzpNR3Bnddy6hnUz4LnoYef7Yo6JckIN8H3BmIfrv/l9T1BZwmI8XeCv4AnsGDsce9JEWtB/T8aRoIJiPusXPwAv1WeBVnMIvjbAjRZofP91di3KnbEFlEoHIcjDjKR6u073uEH07H9S3IroYS5EDjDDM6TAmnbOe5ftZ8S2q+2ypSdZ0aF0CAuEiPLH/tbkD0c+aR0jC9uC2sUzq/rQIsIOd0DtP2S3DcXBUu0tkMjTF2Vohxly2Nv4BAtCXzrpPxKn6WgpGyDoukc7JvQ9uHiWf0IQo75jUrFX0e/wPGZVTReLzmUFEiAaL+cSfLCS4VkkmbdNKn6q2L9e8m8upyedGfZZ3tJYuIsBT8swaimke/cf85rNbZyo75xYji2uwr6odfRG+d3L2d2ZU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(10070799003)(376014)(261223233116899003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?O1cI1L7TDBe7Tbas9p+OJOVFeOXsMGFVffoDQEh+a3ggOtcpNehFJZI9tX?=
 =?iso-8859-1?Q?78j8rPZ+8SWtzZhWwUlkDf3sbtbDDNETCH2QR5WlkHyO1R6hEE2Q5swOUs?=
 =?iso-8859-1?Q?iJbyZ/P+TfjHpIW7lI4XgS1ssSIkiTs9pkWChMrT4R3jEaDJ7Ko8egmv08?=
 =?iso-8859-1?Q?DCN4XlGerB7CxEB0hcR5sA5rwX2ljiNt90KF0aEpKvd8EQMyxGhysqRwh4?=
 =?iso-8859-1?Q?WZSryiKN38cESkcPUhaaKT+My+3ezRmVn5nEyVJp6XbZ3yzrx7LfgPGNGC?=
 =?iso-8859-1?Q?W/kB3hoOeNoLiF7NSh/+sznDdnsapQ4TK5oUIhRqU6ptD9mxr0BJD0oRhs?=
 =?iso-8859-1?Q?lvOFNlhPY6hIEsnkHp2Jrog4WY6+WJeDUGici2af3E4w0U2MxWGS8YN4KZ?=
 =?iso-8859-1?Q?kppOH9kXiB5kBXjD8gVagB1ofyjVXDtrS2h7yu+WJpItFkmxcOn/U58PdB?=
 =?iso-8859-1?Q?1xMN39SmRAiAdpRZ73ho0PCX0zK1Io4J3VbtMHTiZiVsWsVPM6C7yCUnB6?=
 =?iso-8859-1?Q?uivmCy3uHuanmlHpJDErN/p0D7ERomF1ykvYnjhMMK+cZqTBhj6M6o5w89?=
 =?iso-8859-1?Q?I/DndNyIaoSs7ec8D40OnjEsYE4kKwKeUhGsNsjTC+MIwmBPkrjTbSpVWb?=
 =?iso-8859-1?Q?2vS1F1OdRXT0Mz4/fwHbXFNLs79LVpQcfGxW/dbe7uV9LPjwsWmWqeXGUR?=
 =?iso-8859-1?Q?8hOselpT39CCazxIg+VkhEAs0BLhhLiudFZzyOlnayTkzbNnJUzEcfnXup?=
 =?iso-8859-1?Q?Gw6A4k2s8d/jAhQsFBE16aecrOQ59sD0eRzTFg9pntcPxT+qKiWvINqkXX?=
 =?iso-8859-1?Q?Mu5EPoq7cIuHj4C4uLxr86KKSJ04pIWJLdVoM24jYFlOsdKW69gusk/wAb?=
 =?iso-8859-1?Q?MB8BiTw76y2EcnyVd0b2saWZxTmscMHqqzhXrlve5ItQRzZx0Lx7VFpwwK?=
 =?iso-8859-1?Q?6eKYmb3g4MxKHGlR2hMNvLk0DBW6iidkjeaOy3q9um2qDp6Ym2DiFC9HGz?=
 =?iso-8859-1?Q?+v5xYEFt6oWnfsfC8Qn+RNXfFKZH+3nVhqL+MX7g0FfOegjipTpXPoVmA8?=
 =?iso-8859-1?Q?kxltTU+sZG/DRV6gZMLhMX03W2JKRfN9PPxe7+EyVptcigFawmqEWtORmP?=
 =?iso-8859-1?Q?4eOc+eugMCh7eUp4ntb3HkzRGxTxI9Ig/SM8FB2dvT/CfUvopyFmgKltbE?=
 =?iso-8859-1?Q?kba9HlNLuX8s2gypqt7gYx5xpO/2MS/WMVghLqPqLG/QEW0OJO/awI5ane?=
 =?iso-8859-1?Q?yODVzt+N2ZYga+6+nvxls84TyA8aeuu2eBj0AvL9ElAMbLtxjwMY0tahW8?=
 =?iso-8859-1?Q?X2HQ+qWgGrwklsGdxf3315fwdV2w61ua6Kr25b3n822s3GnCF3rBywL2Qg?=
 =?iso-8859-1?Q?BM1I8enj1Y7lsBB6WBLwUwUfVm65v7Fx6ZI4WsOVvrYGhwhgwB6OwQR5iR?=
 =?iso-8859-1?Q?kliM3/qirE2+4BtdQjXhxB1zXdMiDY12n8Sas0CVwDP9EvkROTxdJJGZes?=
 =?iso-8859-1?Q?cXcLRywK4A23RtGxjsRCnQr4WI/cHaI/rbX69aByw8FcJsh9pA/X/KPisZ?=
 =?iso-8859-1?Q?Sb2Xqw7kOnKrJ0/lhanWA4egy3ftkLWmzPKirkwD/wECRLQopkV5qg0m9t?=
 =?iso-8859-1?Q?xp2qfSDqVgqMV0xW/D5L+xqSTGBKsaaY9j6nMfdZTSJVvPdEdsnb1/oyp5?=
 =?iso-8859-1?Q?TMNg57tmi3VHmgARSLjrG1ZkYfNzZQ7i36vvkmHPUaKDCLNIZBIi7tWB9E?=
 =?iso-8859-1?Q?Jreq4CZSZhYFwaLhtO8j/eN0/h3fVw9QGdGaADYn7oChw+tRNV0MnwZ+H9?=
 =?iso-8859-1?Q?gay1kwL4pWOvRhxSiph41WGBDfz5aIvtMwJIJ77usb4jVcAJkpIZ1Q4BzW?=
 =?iso-8859-1?Q?ot?=
x-ms-exchange-antispam-messagedata-1:
 SzUm7bZk4OGrTy/Wdi9MsPWg0Nzo/AwDXu2922nPfb8WjcYsw+ck7+Ob
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: atlr-engineering.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VE1PR06MB7086.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 789e92e3-f542-41c2-ab53-08df670b5014
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 06:57:19.5250
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ba695f87-644d-4185-a9a0-94d2dfd2f6c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pmyLIYwYJiLPlTmonB6fAlPz1VT042Kh9tcfBMkF1J24cF1gjkPMBtapGA6syD7xd2qlhYxcuAK33QQNaCmwhKZ7QDnwr6YYF9z668KV/sg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR06MB533930

Great news, and thanks for the long runs.=0A=
=0A=
Could you reply to the message RAM patch with these numbers, and your Teste=
d-by if you are happy with it? It would show that the problem is =0A=
not only on the Fairphone 2:=0A=
https://lore.kernel.org/r/20261218-smem-msgram-device-v1-1-7866eb6a692d@atl=
r-engineering.com=0A=
=0A=
Happy New Year,=0A=
Alexandre=
