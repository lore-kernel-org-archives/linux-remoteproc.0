Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845487;
	b=g/EBtC6OW4CvhTW5CrO3pbUe9Wg7qFoojdsgNfbIyUgAdKG+tvoqTzxeFtflPxKvz/de
	 R+GZMCLvpyXL8rbeY/xUSBqSd4Y6aOjCdCTK42fTFgUzdVaHzT02w6XnMWFWZKKxw766j
	 qr7Xq9/EfhBQcU6Q9jbo1IysNIf9YWwfNQ/KHbNc7m98nxCniDtXsQsjyBEphcb/Lh/04
	 p23PPddZtdoqnkC9A/V8ywhgoCvIdQocOTR+aMSB61bX867SV/rzOX/WtmqjgwKZ0Ld3e
	 A6ObsaHqMUC+hL93AZPcesXFU+Dt64/gviKGZJxV8JhSdJnbWiWO2pnlOzr6mY981xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845487;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lmg+ikslR31idKC9UZ20eon3RS+kGH3gk1zZA8lai2A=;
	b=cHTvVaXwQDRfL5DtXnnYgyjfITUdWMjvXnWUGX37pjtica1xzlFmpMECom8b/KO2Vsst
	 C5E3rx32ULFTr3KioKNvf7/WE3a3RohmJycGUz7f8lCo1PNx6QZDWk9dxPZNNVbsO1sWJ
	 0A3n5aa3GCZs7H7gsukM3BnPngjEQyew5qAz+S2RF7AccAkNSC3ncooADY/gClyz+H4bT
	 dykIUv50OPyGVZL/d0wwsNH9o72bl5YbBERqxI0BnID8Db6m3/+5ndj+ltSW1Rc8wsJ95
	 B2z07xzOwl1vrhWNO/LFtEdqd68Ns8xnHAWA4vL/H8meoA7MUSWtSsVFgJXj9uKTYew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iZzBxjBb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.45
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011045.outbound.protection.outlook.com [52.101.70.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17B5606A33B;
	Mon, 21 Dec 2026 09:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17B5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iZzBxjBb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bW8yqIBfnZvV+S97eeRI1C5bVkk1CDAyhMTKRXIXTbs3po2iliD1Tj+0fC0i1l1gZy2z+MifXr7O4V/WoWZ8F28oQJ5l1QekVcd7mto6iDlrDd7J8GqmkZIxfDcQqF8Bng+KByr5JvzJk46fSn3Jrv3G6gcDABP5CF9pT8mPeDto/v64Rl8kfR4dGjpN4Urh4iwiEZ6Iq+vAPiTsmqeu6HITM3UWLosVelrC7na4JFiZjMIa/FupPxuUdyub8btjbIpZ2ngCjmCiJHnFrNL8cTRvP2k1Yp1jBPU4ynbcSTyyEeSrpPVlfILuzDggU+RdY7xEEJeisQq+KB+gewORvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lmg+ikslR31idKC9UZ20eon3RS+kGH3gk1zZA8lai2A=;
 b=T+pGAPjJMDeIBgdAnmOuRT9+Q7nxf8OiujiIjDmQKRNvy2rjk5WKuM9EN7nWTsus35jc/jEa9GqCedjMA3hutOOe7vwobH/1jJeX718JTa70Nl5HSrqr6KipTLVMRmIH4D3X7wuplvWLSYuMf4B9TEQTe3g9GHls/JrDFpkpJ5XNj2PeuMgyT+JTLRx8vp+Eus96c1s6ie9nxnwdCvcGlEkDUpBmy84f/SrQ2FNrJPDXDPnNCQel9+QbyMNUiNbsTlSnSk4t9s0oIadbR0HS8X6ImcBCI5V4rLZQbgy/oaaTvjsbOAJpv0mzVJnDdw9y2on3LYzQFMZVXw4+62Z6tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lmg+ikslR31idKC9UZ20eon3RS+kGH3gk1zZA8lai2A=;
 b=iZzBxjBbmYkuKfF/DiTj9GNug+AMOfqVjkUZ9R6ut+aXaHh3eMeGd7cRtrehs3Kj9oF/4Sw9kG9T202vn8dM/tAhAHp2oZUfOLl8gXqHuUiuo0Bodg7KEqSMJzb/YysZs/+Tje5RzmMcCEy9zgm1Kq7r2R8L7OicZYkTi0G4yKL3GSL6r3LpOjl4FQhMgeIcFcfuR93LCffzCDXPFYFhMX/NhRZvfnWvygzrwqAVEr3zX06RtIJr4jhAqS4UdRceZyU2riMix7i65CQki5YkdhiIrRP1QSOgSbTFECOgKZSexzLEv+vUV5MoTUoTZ0aLvFN49r+yxyVMvX8zlPmH/w==
Received: from AS9PR04CA0121.eurprd04.prod.outlook.com (2603:10a6:20b:531::26)
 by VI1PR10MB7691.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1c7::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:31:16 +0000
Received: from AMS1EPF0000009A.eurprd02.prod.outlook.com
 (2603:10a6:20b:531:cafe::8f) by AS9PR04CA0121.outlook.office365.com
 (2603:10a6:20b:531::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:31:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF0000009A.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:31:15 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:32:50 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:31:12 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Mon, 21 Dec 2026 10:31:01 +0100
Subject: [PATCH v25 4/6] remoteproc: Add TEE support
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261221-rproc_tee_v23-b4-v25-4-4d6ee8c549af@foss.st.com>
References: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
In-Reply-To: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
To: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>,
	"Sumit Garg" <sumit.garg@kernel.org>
CC: <linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
X-Mailer: b4 0.13.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009A:EE_|VI1PR10MB7691:EE_
X-MS-Office365-Filtering-Correlation-Id: f4de2fb2-3f34-42a2-4a21-08df5f452938
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|7416014|1800799024|36860700016|56012099006|5023799004|11063799006|6133799003|261009223327099003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|3023799007|921020|22082099003|18002099003|261026130827099003|261102130727099003|261022113327099003|261022075727099003|261102123227099003|261021121427099003|261021135927099003|261028144727099003|261022115727099003|261022105027099003|261026135527099003|261021130227099003|261026121527099003|261021123027099003|261026140227099003|261021133027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GRKKzucSDLYkeAsJW5vgeknNiC8QLnAbzFyCW+qiduBm+XK+3V/j4fey+aShvDccyxN+6Nz5kqfGJd6R7H24OUvu/phS4M5Mx0XSRF1ZUzvxx9QtCYGuy1cBtsKksNMC0/Kdz84DeLZ0M1c4V/D+0sOL4esLQ6CK7wjiV5yCNXv3NE9nOWj7GVXNmRCcrlDB4k0vhHnvUuF8coX8vc5bCrshQo8/MmI0U5nKB2NbBo7v9qhOmyh5XRnIo9ywiJEKhx77DPiiGjp56wveOIMcyBZabMlGruXum86LRhMSGYLOED6aRZjpxQ19JnC/+Sb5PTAnVWpJR6QNZe/dbbuWZZeZNUlzaUsOlxO4HN6z3/eqRi4C6Zl+382FAgWXz1f65XhxHpVVvzDs53T9REQ4rpSEdDomV+AwlFO7wgU1//CmFftF+z7FgAVbvMtDU8SA71OyH1kaLN2phOwv4Abq+RXzEUQhCObOjs3Y1Lwo6HaX5K5y4GT37dkyXzPJVVi34TZ9vEs5noMwjzaRimHFpg0l/dfcse8H6NBDGylU5+Pq+VeICHDFHxHUYGuqveYJr0pFa8Ka0Jo6EF/QDO+EfOnG+8M8GM0n/EXGxiPAvjs4joFIccqhZuluKqJskNHwTpqjgMB2Cot7Na88IY8ab8ZxEJ1twi4jDlt/82Mso18Nns/lYodkgpGLHSDb33wWgdQv530TvnpHI6bW3pQUQkPaGjq86j3S+0i9jracDf6XWssEe0P+Bfci63XqYMhU
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(7416014)(1800799024)(36860700016)(56012099006)(5023799004)(11063799006)(6133799003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(3023799007)(921020)(22082099003)(18002099003)(261026130827099003)(261102130727099003)(261022113327099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021135927099003)(261028144727099003)(261022115727099003)(261022105027099003)(261026135527099003)(261021130227099003)(261026121527099003)(261021123027099003)(261026140227099003)(261021133027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aWdTgUXh3kTOiZ12bBvBrsGEvkowFZU2lO8T3UjnfrP+zXhQKJluQL9vasnrJzBsrzuebjBEcjfMi01R2U/vG3dHZ9BZrUG0vZ5iCk5/pX5D+gCZa5XcjemO2jiBiN21qxZe6lkqLNTBNV9EO17tIHhPMCC8PXUO3Nfmkw5p675h8uED497AtFsKG09kYwERPo9U0PWy7yizk2hpBevWvMColYb/T7T3/rU/Q/Mo8zXdU/68a/IUMpRlHMpEOSXoe3Rse3g12gWuOzcoV7xYzTF2PsfoSPrZMAmKpH0NhCQgDFkJvGdYRJCW5z8VCEh78QM9SRdfLNkKsHDGar14Ab9WByCG5J8Gv1BT8jKEyompDFWs+EGXByBC+vN9IlWRp5yN7pQsbLpXtkKGkL5H0j462DrnHgpA9k5Rt/lKYPhXG2YcXwEgeTVuXH6XzYvQ
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:31:15.7925
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f4de2fb2-3f34-42a2-4a21-08df5f452938
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7691

Add a remoteproc TEE (Trusted Execution Environment) driver that will be
probed by the TEE bus. If the associated Trusted application is supported
on the secure part, this driver offers a client interface to load firmware
by the secure part.
This firmware could be authenticated by the secure trusted application.

A specificity of the implementation is that the firmware has to be
authenticated and optionally decrypted to access the resource table.

At probe time, the remoteproc platform driver calls rproc_tee_get_device()
to defer its probe until the remoteproc TEE backend is bound, and links its
device to the backend device, so that it is unbound first.

Consequently, the boot sequence is:

0) rproc_prepare_device --> rproc_tee_open_session
   remoteproc TEE:
   - Opens a session with the TEE application for the remote processor.

1) rproc_parse_fw --> rproc_tee_parse_fw
   remoteproc TEE:
   - Requests the TEE application to authenticate and load the firmware
     in the remote processor memories.
   - Requests the TEE application for the address of the resource table.
   - Creates a copy of the resource table stored in rproc->cached_table.

2) rproc_load_segments --> rproc_tee_load_fw
   remoteproc TEE:
   - Requests the TEE application to load the firmware. Nothing is done
     at the TEE application as the firmware is already loaded.
   - In case of recovery, the TEE application has to reload the firmware.

3) rproc_tee_find_loaded_rsc_table
   remoteproc TEE requests the TEE application for the address of the
   resource table.

4) rproc_start --> rproc_tee_start
   - Requests the TEE application to start the remote processor.

The shutdown sequence is:

5) rproc_stop --> rproc_tee_stop
   - Requests the TEE application to stop the remote processor.

6) rproc_tee_release_fw
   This function is used to request the TEE application to perform actions
   to return to the initial state on stop or on error during the boot
   sequence.

7) rproc_unprepare_device --> rproc_tee_close_session
   - Closes the session with the TEE application.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---

Version 25 updates:
- Replace rproc_tee_register()/rproc_tee_unregister():
  - rproc_tee_open_session()/rproc_tee_close_session() open and close
    the TEE session and register the remote processor; they are called
    from the rproc prepare()/unprepare() operations,
  - rproc_add()/rproc_del() are no more called by the TEE driver,
  - new rproc_tee_get_device(), which returns -EPROBE_DEFER until the
    backend is bound, so that the platform driver can create the device
    link to the backend from its probe.
- Rename struct rproc_tee to struct rproc_tee_interface.
- Reword the Kconfig entry.
- Introduce rproc_tee_invoke() to factorize the TA command invocation,
  use guard() and lockdep_assert_held() for ctx_lock.
- Drop the session_open flag, the device link unbinds the remoteproc
  client before the backend; rproc_tee_remove() only closes leftover
  sessions.
- Drop the useless tee_drv.h include from remoteproc_tee.h.
- rproc_tee_find_loaded_rsc_table() no more overwrites rproc->table_sz
  and rejects a resource table size mismatch on recovery (Sashiko).
- Validate the resource table returned by the TA: header size, address
  range and offsets array (Sashiko).
- Log against the rproc device when ctx_lock is not held (Sashiko).
- Add the missing linux/export.h include (Sashiko).

Version 23 updates:
- Drop the TA-UUID compatible node: the TA is discovered on the TEE bus
  by UUID only, and st,rproc-tee now references the linaro,optee-tz node.
  rproc_tee_register() checks the phandle target compatible instead of
  comparing it with an of_node attached to the TEE client device.
- Remove uuid_to_str(), of_find_compatible_node() and
  device_add_of_node()/device_remove_of_node().
- rproc_add() is now called without ctx_lock (deadlock with auto-boot)
- teardown paths use mutex_lock()
- rproc_tee_unregister() always calls rproc_del()
- backend removal under ctx_lock, with sessions closed the resource-table
  address and size are checked
- REMOTEPROC_TEE is now tristate
- rproc_tee_pa_to_da() is removed (no more used since v22).

Version 22 updates:
- Revert to version 19, as the st,stm32-rproc-tee compatible has been
  rejected. As a consequence, we cannot have a rproc_stm32-tee.c driver
  and must reuse the rproc_stm32.c driver.
- Protect rproc_to_trproc() with lockdep_assert_held().

Version 21 updates:
- introduce uuid_to_str() to comput the compatible from the TEE UUID
- update rproc_tee_register() to provide phandle referenced in the
  remoteproc driver client.
- use device_link_add() to link the remoteproc driver client.

Version 20 updates:
- rework probe. the remoteproc-tee now probe the remoteproc devices
  defined in device tree as child.
  - creation of rproc-service-80a4c275-0a47-4905-8285-1486a9771a08 compatible
  - use of of_find_compatible_node() to find node in DT
  - use of of_platform_populate() to probe remoteproc devices
- remove device_link_add() as now managed by of_platform_populate)
- add "auto_boot" parameter in rproc_tee_register()
- rename TA_RPROC_FW_CMD_* TEE CMD in  TA_RPROC_CMD_* command
- use of DEFINE_MUTEX

Version 19 updates:
- rework/fix function headers
- use memremap instead of ioremap for the resource table.
- realign comments to 80 chars limit, with few exceptions for readability
- replace spinlock by mutex and and protect APIs from concurrent access
- add support of 64-bit address in rproc_tee_get_loaded_rsc_table()
- update copyright year

Version 18 updates
Fix warning:
warning: EXPORT_SYMBOL() is used, but #include <linux/export.h> is missing
---
 drivers/remoteproc/Kconfig          |  12 +
 drivers/remoteproc/Makefile         |   1 +
 drivers/remoteproc/remoteproc_tee.c | 667 ++++++++++++++++++++++++++++++++++++
 include/linux/remoteproc_tee.h      |  97 ++++++
 4 files changed, 777 insertions(+)

diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
index 70dec8c3fe4e..de9b75b23343 100644
--- a/drivers/remoteproc/Kconfig
+++ b/drivers/remoteproc/Kconfig
@@ -32,6 +32,17 @@ config AMD_MBV_BRAM_REMOTEPROC
 
 	  If unsure, say N.
 
+config REMOTEPROC_TEE
+	tristate "Remoteproc lifecycle handled by a TEE application"
+	depends on OPTEE
+	help
+	  Support for a remote processor that is managed by an application
+	  running in a Trusted Execution Environment (TEE). This application is
+	  responsible for loading the remote processor firmware image and
+	  managing its lifecycle.
+
+	  It's safe to say N if the remote processor is not managed by a TEE.
+
 config IMX_REMOTEPROC
 	tristate "i.MX remoteproc support"
 	depends on ARCH_MXC
@@ -326,6 +337,7 @@ config ST_SLIM_REMOTEPROC
 config STM32_RPROC
 	tristate "STM32 remoteproc support"
 	depends on ARCH_STM32 || COMPILE_TEST
+	depends on REMOTEPROC_TEE || !REMOTEPROC_TEE
 	select MAILBOX
 	help
 	  Say y here to support STM32 MCU processors via the
diff --git a/drivers/remoteproc/Makefile b/drivers/remoteproc/Makefile
index 689686de0d41..fb72038d0274 100644
--- a/drivers/remoteproc/Makefile
+++ b/drivers/remoteproc/Makefile
@@ -11,6 +11,7 @@ remoteproc-y				+= remoteproc_sysfs.o
 remoteproc-y				+= remoteproc_virtio.o
 remoteproc-y				+= remoteproc_elf_loader.o
 obj-$(CONFIG_REMOTEPROC_CDEV)		+= remoteproc_cdev.o
+obj-$(CONFIG_REMOTEPROC_TEE)		+= remoteproc_tee.o
 obj-$(CONFIG_AMD_MBV_BRAM_REMOTEPROC)	+= amd_mbv_bram_rproc.o
 obj-$(CONFIG_IMX_REMOTEPROC)		+= imx_rproc.o
 obj-$(CONFIG_IMX_DSP_REMOTEPROC)	+= imx_dsp_rproc.o
diff --git a/drivers/remoteproc/remoteproc_tee.c b/drivers/remoteproc/remoteproc_tee.c
new file mode 100644
index 000000000000..a74120041a5a
--- /dev/null
+++ b/drivers/remoteproc/remoteproc_tee.c
@@ -0,0 +1,667 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (C) STMicroelectronics 2025
+ * Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
+ */
+
+#include <linux/export.h>
+#include <linux/firmware.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/mutex.h>
+#include <linux/remoteproc.h>
+#include <linux/remoteproc_tee.h>
+#include <linux/slab.h>
+#include <linux/tee_drv.h>
+
+#include "remoteproc_internal.h"
+
+#define MAX_TEE_PARAM_ARRAY_MEMBER	4
+
+/*
+ * Authentication and load of the firmware image in the remote processor
+ * memories by the TEE. After this step the firmware is installed in destination
+ * memories, which can then be locked to prevent access by Linux.
+ *
+ * [in]  params[0].value.a: remote processor identifier
+ * [in]  params[1].memref:  buffer containing a temporary copy of the signed
+ *			    image to load.
+ */
+#define TA_RPROC_CMD_LOAD_FW		1
+#define TA_RPROC_CMD_LOAD_FW_N_PARAMS	2
+
+/*
+ * Start the remote processor by the TEE
+ *
+ * [in]  params[0].value.a: remote processor identifier
+ */
+#define TA_RPROC_CMD_START		2
+#define TA_RPROC_CMD_START_N_PARAMS	1
+/*
+ * Stop the remote processor by the TEE
+ *
+ * [in]  params[0].value.a: remote processor identifier
+ */
+#define TA_RPROC_CMD_STOP		3
+#define TA_RPROC_CMD_STOP_N_PARAMS	1
+
+/*
+ * Return the address of the resource table, or 0 if not found.
+ *
+ * [in]  params[0].value.a: remote processor identifier
+ * [out] params[1].value.a: 32bit LSB resource table memory address
+ * [out] params[1].value.b: 32bit MSB resource table memory address
+ * [out] params[2].value.a: 32bit LSB resource table memory size
+ * [out] params[2].value.b: 32bit MSB resource table memory size
+ */
+#define TA_RPROC_CMD_GET_RSC_TABLE		4
+#define TA_RPROC_CMD_GET_RSC_TABLE_N_PARAMS	3
+/*
+ * Release remote processor firmware images and associated resources.
+ * This command should be used in case an error occurs between the loading of
+ * the firmware images (TA_RPROC_CMD_LOAD_FW) and the starting of the remote
+ * processor (TA_RPROC_CMD_START) or after stopping the remote processor
+ * to release associated resources (TA_RPROC_CMD_STOP).
+ *
+ * [in]  params[0].value.a: remote processor identifier
+ */
+#define TA_RPROC_CMD_RELEASE_FW			6
+#define TA_RPROC_CMD_RELEASE_FW_N_PARAMS	1
+
+/**
+ * struct rproc_tee_context - Global TEE backend context
+ * @rproc_list: List of registered TEE-backed remoteprocs
+ * @tee_ctx:    TEE context handle
+ * @dev:        TEE client device
+ */
+struct rproc_tee_context {
+	struct list_head	rproc_list;
+	struct tee_context	*tee_ctx;
+	struct device		*dev;
+};
+
+/**
+ * struct rproc_tee_interface - TEE remoteproc structure
+ * @node:       Reference in global list
+ * @rproc:      Remoteproc reference
+ * @rproc_id:   remote processor identifier
+ * @session_id: TEE session identifier
+ */
+struct rproc_tee_interface {
+	struct list_head node;
+	struct rproc *rproc;
+	u32 rproc_id;
+	u32 session_id;
+};
+
+static struct rproc_tee_context rproc_tee_ctx = {
+	.rproc_list = LIST_HEAD_INIT(rproc_tee_ctx.rproc_list),
+};
+
+static DEFINE_MUTEX(ctx_lock); /* Protects concurrent manipulations of the rproc_tee_ctx*/
+
+static struct rproc_tee_interface *rproc_to_trproc(struct rproc *rproc)
+{
+	struct rproc_tee_interface *trproc;
+
+	lockdep_assert_held(&ctx_lock);
+
+	list_for_each_entry(trproc, &rproc_tee_ctx.rproc_list, node) {
+		if (trproc->rproc == rproc)
+			return trproc;
+	}
+
+	return NULL;
+}
+
+static int rproc_tee_invoke(struct rproc *rproc, u32 cmd,
+			    struct tee_param *param, unsigned int num_params)
+{
+	struct tee_ioctl_invoke_arg arg = {};
+	struct rproc_tee_interface *trproc;
+	int ret;
+
+	lockdep_assert_held(&ctx_lock);
+
+	if (!rproc_tee_ctx.dev)
+		return -ENODEV;
+
+	trproc = rproc_to_trproc(rproc);
+	if (!trproc)
+		return -EINVAL;
+
+	arg.func = cmd;
+	arg.session = trproc->session_id;
+	arg.num_params = num_params;
+	param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT;
+	param[0].u.value.a = trproc->rproc_id;
+
+	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
+	if (ret < 0 || arg.ret) {
+		dev_err(rproc_tee_ctx.dev, "TA cmd %u failed, TEE err: %#x, ret: %d\n",
+			cmd, arg.ret, ret);
+		return ret ?: -EIO;
+	}
+
+	return 0;
+}
+
+static int rproc_tee_sanity_check(const struct device_node *tee_np)
+{
+	lockdep_assert_held(&ctx_lock);
+
+	/* Only OP-TEE implements the remoteproc TA today */
+	if (!of_device_is_compatible(tee_np, "linaro,optee-tz"))
+		return -EINVAL;
+
+	/* Backend not probed yet */
+	if (!rproc_tee_ctx.dev)
+		return -EPROBE_DEFER;
+
+	return 0;
+}
+
+/**
+ * rproc_tee_release_fw() - Release the firmware for a TEE-based remote processor
+ * @rproc: Pointer to the struct rproc representing the remote processor
+ *
+ * This function invokes the TA_RPROC_CMD_RELEASE_FW TEE client function to
+ * release the firmware. It should only be called when the remoteproc state is
+ * RPROC_OFFLINE or RPROC_DETACHED. The function requests the TEE remoteproc
+ * application to release the firmware loaded by rproc_tee_load_fw().
+ * If the firmware release is skipped, the TA would keep the previous firmware
+ * loaded.
+ *
+ * The request is ignored if the rproc state is RPROC_DETACHED as the remote
+ * processor is still running.
+ */
+void rproc_tee_release_fw(struct rproc *rproc)
+{
+	struct tee_param param[TA_RPROC_CMD_RELEASE_FW_N_PARAMS] = {};
+
+	guard(mutex)(&ctx_lock);
+
+	if (!rproc_tee_ctx.dev) {
+		dev_err(&rproc->dev, "no device available\n");
+		return;
+	}
+
+	/*
+	 * If the remote processor state is RPROC_DETACHED, just ignore the
+	 * request, as the remote processor is still running.
+	 */
+	if (rproc->state == RPROC_DETACHED)
+		return;
+
+	if (rproc->state != RPROC_OFFLINE) {
+		dev_err(rproc_tee_ctx.dev, "unexpected rproc state: %d\n",
+			rproc->state);
+		return;
+	}
+	rproc_tee_invoke(rproc, TA_RPROC_CMD_RELEASE_FW, param,
+			 TA_RPROC_CMD_RELEASE_FW_N_PARAMS);
+}
+EXPORT_SYMBOL_GPL(rproc_tee_release_fw);
+
+/**
+ * rproc_tee_load_fw() - Load firmware from TEE application
+ * @rproc: Pointer to the struct rproc representing the remote processor
+ * @fw: Pointer to the firmware structure containing the firmware data and size
+ *
+ * This function invokes the TA_RPROC_CMD_LOAD_FW TEE client function to load
+ * the firmware. It registers the fw->data as a shared memory region with the
+ * TEE, and requests the TEE to load the firmware. This function can be called
+ * twice during the remote processor boot: first by rproc_tee_parse_fw() to
+ * access the resource table, then through the rproc load() operation. The
+ * TEE application ignores the second request if the firmware is already
+ * loaded.
+ *
+ * Return: 0 on success, or an error code on failure
+ */
+int rproc_tee_load_fw(struct rproc *rproc, const struct firmware *fw)
+{
+	struct tee_param param[TA_RPROC_CMD_LOAD_FW_N_PARAMS] = {};
+	struct tee_shm *fw_shm;
+	int ret;
+
+	guard(mutex)(&ctx_lock);
+
+	if (!rproc_tee_ctx.dev)
+		return -ENODEV;
+
+	fw_shm = tee_shm_register_kernel_buf(rproc_tee_ctx.tee_ctx,
+					     (void *)fw->data, fw->size);
+	if (IS_ERR(fw_shm))
+		return PTR_ERR(fw_shm);
+
+	/* Provide the address of the firmware image */
+	param[1] = (struct tee_param) {
+		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT,
+		.u.memref = {
+			.shm = fw_shm,
+			.size = fw->size,
+			.shm_offs = 0,
+		},
+	};
+
+	ret = rproc_tee_invoke(rproc, TA_RPROC_CMD_LOAD_FW, param,
+			       TA_RPROC_CMD_LOAD_FW_N_PARAMS);
+
+	tee_shm_free(fw_shm);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(rproc_tee_load_fw);
+
+static int rproc_tee_get_loaded_rsc_table(struct rproc *rproc,
+					  phys_addr_t *rsc_pa, size_t *table_sz)
+{
+	struct tee_param param[TA_RPROC_CMD_GET_RSC_TABLE_N_PARAMS] = {};
+	u64 pa, size;
+	int ret;
+
+	guard(mutex)(&ctx_lock);
+
+	param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;
+	param[2].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;
+
+	ret = rproc_tee_invoke(rproc, TA_RPROC_CMD_GET_RSC_TABLE, param,
+			       TA_RPROC_CMD_GET_RSC_TABLE_N_PARAMS);
+	if (ret < 0)
+		return ret;
+
+	/* The TA returns each value as two 32-bit words (LSB in a, MSB in b) */
+	pa = (param[1].u.value.b << 32) | lower_32_bits(param[1].u.value.a);
+	size = (param[2].u.value.b << 32) | lower_32_bits(param[2].u.value.a);
+
+	if (!size) {
+		*rsc_pa = 0;
+		*table_sz = 0;
+		return 0;
+	}
+
+	/*
+	 * Reject values the kernel cannot represent instead of truncating them,
+	 * a table ending beyond the physical address space, and a table too
+	 * small to hold its header.
+	 */
+	if (!rproc_u64_fit_in_size_t(size) || pa > PHYS_ADDR_MAX ||
+	    size - 1 > PHYS_ADDR_MAX - pa ||
+	    size < sizeof(struct resource_table)) {
+		dev_err(rproc_tee_ctx.dev,
+			"invalid resource table %#llx+%#llx\n", pa, size);
+		return -EINVAL;
+	}
+
+	*rsc_pa = pa;
+	*table_sz = size;
+
+	return 0;
+}
+
+/**
+ * rproc_tee_parse_fw() - Get the resource table from TEE application
+ * @rproc: Pointer to the struct rproc representing the remote processor
+ * @fw: Pointer to the firmware structure containing the firmware data and size
+ *
+ * This function retrieves the loaded resource table and creates a cached_table
+ * copy. Since the firmware image is signed and potentially encrypted, the
+ * firmware must be loaded first to access the loaded resource table.
+ *
+ * Return: 0 on success, or an error code on failure
+ */
+int rproc_tee_parse_fw(struct rproc *rproc, const struct firmware *fw)
+{
+	struct resource_table *table;
+	phys_addr_t rsc_table;
+	void *rsc_va;
+	size_t table_sz;
+	int ret;
+
+	if (!rproc)
+		return -EINVAL;
+
+	/* We need first to Load the firmware, to be able to get the resource table. */
+	ret = rproc_tee_load_fw(rproc, fw);
+	if (ret)
+		return ret;
+
+	ret = rproc_tee_get_loaded_rsc_table(rproc, &rsc_table, &table_sz);
+	if (ret)
+		goto release_fw;
+
+	/* A missing resource table is valid for some firmware images. */
+	if (!table_sz) {
+		rproc->table_ptr = NULL;
+		rproc->table_sz = 0;
+		return 0;
+	}
+
+	/*
+	 * We assume here that the memory mapping is the same between the TEE
+	 * and Linux kernel contexts. Else a new TEE remoteproc service could be
+	 * needed to get a copy of the resource table.
+	 */
+	rsc_va = memremap(rsc_table, table_sz, MEMREMAP_WC);
+	if (!rsc_va) {
+		dev_err(&rproc->dev, "Unable to map memory region: %pa+%zx\n",
+			&rsc_table, table_sz);
+		ret = -ENOMEM;
+		goto release_fw;
+	}
+
+	/*
+	 * Create a copy of the resource table to have the same behavior as the
+	 * ELF loader. This cached table will be used by the remoteproc core
+	 * after the remoteproc stops to free resources and for crash recovery
+	 * to reapply the settings.
+	 * The cached table will be freed by the remoteproc core.
+	 */
+	table = kmemdup(rsc_va, table_sz, GFP_KERNEL);
+	memunmap(rsc_va);
+
+	if (!table) {
+		ret = -ENOMEM;
+		goto release_fw;
+	}
+
+	/* Make sure the offsets array isn't truncated */
+	if (struct_size(table, offset, table->num) > table_sz) {
+		dev_err(&rproc->dev, "resource table incomplete\n");
+		kfree(table);
+		ret = -EINVAL;
+		goto release_fw;
+	}
+
+	rproc->cached_table = table;
+	rproc->table_ptr = rproc->cached_table;
+	rproc->table_sz = table_sz;
+
+	return 0;
+
+release_fw:
+	rproc_tee_release_fw(rproc);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(rproc_tee_parse_fw);
+
+/**
+ * rproc_tee_find_loaded_rsc_table() - Find the loaded resource table loaded by
+ *				       the TEE application
+ * @rproc: Pointer to the struct rproc representing the remote processor
+ * @fw: Pointer to the firmware structure containing the firmware data and size
+ *
+ * This function retrieves the physical address and size of the resource table
+ * loaded by the TEE application.
+ *
+ * Return: pointer to the resource table if found, or NULL if not found, if its
+ * size is 0 or if it differs from the size retrieved by rproc_tee_parse_fw()
+ */
+struct resource_table *rproc_tee_find_loaded_rsc_table(struct rproc *rproc,
+						       const struct firmware *fw)
+{
+	phys_addr_t rsc_table;
+	size_t table_sz;
+	int ret;
+
+	ret = rproc_tee_get_loaded_rsc_table(rproc, &rsc_table, &table_sz);
+	if (ret || !table_sz)
+		return NULL;
+
+	/* rproc_start() copies rproc->table_sz bytes of the cached table here */
+	if (table_sz != rproc->table_sz) {
+		dev_err(&rproc->dev, "resource table size mismatch: %zu != %zu\n",
+			table_sz, rproc->table_sz);
+		return NULL;
+	}
+
+	/*
+	 * At this step the memory area that contains the resource table should
+	 * have been registered by the remote proc platform driver and allocated
+	 * by rproc_alloc_registered_carveouts().
+	 */
+	return rproc_pa_to_va(rproc, rsc_table, table_sz, NULL);
+}
+EXPORT_SYMBOL_GPL(rproc_tee_find_loaded_rsc_table);
+
+/**
+ * rproc_tee_start() - Request the TEE application to start the remote processor
+ * @rproc: Pointer to the struct rproc representing the remote processor
+ *
+ * This function invokes the TA_RPROC_CMD_START command to start the remote
+ * processor.
+ *
+ * Return: 0 on success, negative errno on failure
+ */
+int rproc_tee_start(struct rproc *rproc)
+{
+	struct tee_param param[TA_RPROC_CMD_START_N_PARAMS] = {};
+
+	guard(mutex)(&ctx_lock);
+
+	return rproc_tee_invoke(rproc, TA_RPROC_CMD_START, param,
+				TA_RPROC_CMD_START_N_PARAMS);
+}
+EXPORT_SYMBOL_GPL(rproc_tee_start);
+
+/**
+ * rproc_tee_stop() - Request the TEE application to stop the remote processor
+ * @rproc: Pointer to the struct rproc representing the remote processor
+ *
+ * This function invokes the TA_RPROC_CMD_STOP command to stop the remote
+ * processor.
+ *
+ * Return: 0 on success, negative errno on failure
+ */
+int rproc_tee_stop(struct rproc *rproc)
+{
+	struct tee_param param[TA_RPROC_CMD_STOP_N_PARAMS] = {};
+
+	guard(mutex)(&ctx_lock);
+
+	return rproc_tee_invoke(rproc, TA_RPROC_CMD_STOP, param,
+				TA_RPROC_CMD_STOP_N_PARAMS);
+}
+EXPORT_SYMBOL_GPL(rproc_tee_stop);
+
+/**
+ * rproc_tee_get_device() - Get the TEE backend device
+ * @tee_np: TEE firmware node referenced by the remote processor
+ *
+ * Intended to be called from the probe of a client rproc driver, which links
+ * its device to the returned one so that the driver core unbinds it before the
+ * TEE backend. The caller must release the reference with put_device().
+ *
+ * Return: the backend device on success, ERR_PTR(-EPROBE_DEFER) if the backend
+ * is not probed yet, or another ERR_PTR() on failure.
+ */
+struct device *rproc_tee_get_device(const struct device_node *tee_np)
+{
+	int ret;
+
+	guard(mutex)(&ctx_lock);
+
+	ret = rproc_tee_sanity_check(tee_np);
+	if (ret)
+		return ERR_PTR(ret);
+
+	/* The backend may unbind as soon as ctx_lock is released */
+	return get_device(rproc_tee_ctx.dev);
+}
+EXPORT_SYMBOL_GPL(rproc_tee_get_device);
+
+/**
+ * rproc_tee_open_session() - Open the TEE session to control the remote
+ *			      processor
+ * @rproc: Pointer to the struct rproc representing the remote processor
+ * @tee_phandle: Backend phandle args (np + 1 cell: rproc_id)
+ *
+ * The phandle must point to the TEE firmware node. This function registers
+ * @rproc to the TEE backend until rproc_tee_close_session() is called. It is
+ * intended to be called from the rproc prepare() operation.
+ *
+ * Return: 0 on success or a negative error code.
+ */
+int rproc_tee_open_session(struct rproc *rproc,
+			   const struct of_phandle_args *tee_phandle)
+{
+	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
+	struct tee_ioctl_open_session_arg sess_arg = {};
+	struct tee_client_device *tee_device;
+	struct rproc_tee_interface *trproc;
+	int ret;
+
+	if (!tee_phandle || !tee_phandle->np || tee_phandle->args_count < 1)
+		return -EINVAL;
+
+	guard(mutex)(&ctx_lock);
+
+	ret = rproc_tee_sanity_check(tee_phandle->np);
+	if (ret)
+		return ret;
+
+	if (rproc_to_trproc(rproc))
+		return -EBUSY;
+
+	trproc = kzalloc_obj(*trproc);
+	if (!trproc)
+		return -ENOMEM;
+
+	tee_device = to_tee_client_device(rproc_tee_ctx.dev);
+	memcpy(sess_arg.uuid, tee_device->id.uuid.b, TEE_IOCTL_UUID_LEN);
+
+	sess_arg.clnt_login = TEE_IOCTL_LOGIN_REE_KERNEL;
+	sess_arg.num_params = 1;
+
+	param[0] = (struct tee_param) {
+		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
+		.u.value.a = tee_phandle->args[0],
+	};
+
+	ret = tee_client_open_session(rproc_tee_ctx.tee_ctx, &sess_arg, param);
+	if (ret < 0 || sess_arg.ret != 0) {
+		dev_err(&rproc->dev, "tee_client_open_session failed, err: %#x\n",
+			sess_arg.ret);
+		kfree(trproc);
+		return ret ?: -EINVAL;
+	}
+
+	trproc->rproc_id = tee_phandle->args[0];
+	trproc->session_id = sess_arg.session;
+	trproc->rproc = rproc;
+	list_add(&trproc->node, &rproc_tee_ctx.rproc_list);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(rproc_tee_open_session);
+
+static int rproc_tee_release_session(struct rproc_tee_interface *trproc)
+{
+	int ret;
+
+	lockdep_assert_held(&ctx_lock);
+
+	ret = tee_client_close_session(rproc_tee_ctx.tee_ctx,
+				       trproc->session_id);
+	list_del(&trproc->node);
+	kfree(trproc);
+
+	return ret;
+}
+
+/**
+ * rproc_tee_close_session() - Close the TEE session opened with
+ *			       rproc_tee_open_session()
+ * @rproc: Pointer to the struct rproc representing the remote processor
+ *
+ * This function unregisters @rproc from the TEE backend. It is intended to be
+ * called from the rproc unprepare() operation.
+ *
+ * Return: 0 on success, or an error code on failure
+ */
+int rproc_tee_close_session(struct rproc *rproc)
+{
+	struct rproc_tee_interface *trproc;
+	int ret;
+
+	guard(mutex)(&ctx_lock);
+
+	trproc = rproc_to_trproc(rproc);
+	if (!trproc)
+		return -EINVAL;
+
+	ret = rproc_tee_release_session(trproc);
+	if (ret < 0)
+		dev_err(&rproc->dev, "rproc tee close session fails, err: %d\n",
+			ret);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(rproc_tee_close_session);
+
+static int rproc_tee_ctx_match(struct tee_ioctl_version_data *ver,
+			       const void *data)
+{
+	/* Today we support only OP-TEE; could be extended to other TEEs */
+	return ver->impl_id == TEE_IMPL_ID_OPTEE;
+}
+
+static const struct tee_client_device_id rproc_tee_id_table[] = {
+	{UUID_INIT(0x80a4c275, 0x0a47, 0x4905, 0x82, 0x85, 0x14, 0x86, 0xa9,
+		   0x77, 0x1a, 0x08)},
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(tee, rproc_tee_id_table);
+
+static int rproc_tee_probe(struct tee_client_device *tee_dev)
+{
+	struct tee_context *tee_ctx;
+
+	/* Open context with TEE driver */
+	tee_ctx = tee_client_open_context(NULL, rproc_tee_ctx_match, NULL, NULL);
+	if (IS_ERR(tee_ctx))
+		return PTR_ERR(tee_ctx);
+
+	guard(mutex)(&ctx_lock);
+
+	rproc_tee_ctx.dev = &tee_dev->dev;
+	rproc_tee_ctx.tee_ctx = tee_ctx;
+
+	return 0;
+}
+
+static void rproc_tee_remove(struct tee_client_device *tee_dev)
+{
+	struct rproc_tee_interface *trproc, *tmp;
+
+	guard(mutex)(&ctx_lock);
+	/*
+	 * The device link created by the client rproc driver unbinds it, and
+	 * so closes its session, before the TEE device: the list is expected to
+	 * be empty here. A session can only remain if its client was bound
+	 * while the TEE device was already unbinding.
+	 */
+	list_for_each_entry_safe(trproc, tmp, &rproc_tee_ctx.rproc_list, node) {
+		dev_warn(&tee_dev->dev, "rproc %u session still open\n",
+			 trproc->rproc_id);
+		rproc_tee_release_session(trproc);
+	}
+	rproc_tee_ctx.dev = NULL;
+	tee_client_close_context(rproc_tee_ctx.tee_ctx);
+	rproc_tee_ctx.tee_ctx = NULL;
+}
+
+static struct tee_client_driver rproc_tee_fw_driver = {
+	.id_table	= rproc_tee_id_table,
+	.probe		= rproc_tee_probe,
+	.remove		= rproc_tee_remove,
+	.driver		= {
+		.name		= KBUILD_MODNAME,
+	},
+};
+
+module_tee_client_driver(rproc_tee_fw_driver);
+
+MODULE_DESCRIPTION("remote processor TEE module");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/remoteproc_tee.h b/include/linux/remoteproc_tee.h
new file mode 100644
index 000000000000..89ce7416fd65
--- /dev/null
+++ b/include/linux/remoteproc_tee.h
@@ -0,0 +1,97 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Copyright(c) 2025 STMicroelectronics
+ */
+
+#ifndef REMOTEPROC_TEE_H
+#define REMOTEPROC_TEE_H
+
+#include <linux/err.h>
+#include <linux/firmware.h>
+#include <linux/remoteproc.h>
+
+#if IS_ENABLED(CONFIG_REMOTEPROC_TEE)
+
+struct device *rproc_tee_get_device(const struct device_node *tee_np);
+int rproc_tee_open_session(struct rproc *rproc,
+			   const struct of_phandle_args *tee_phandle);
+int rproc_tee_close_session(struct rproc *rproc);
+int rproc_tee_parse_fw(struct rproc *rproc, const struct firmware *fw);
+int rproc_tee_load_fw(struct rproc *rproc, const struct firmware *fw);
+void rproc_tee_release_fw(struct rproc *rproc);
+struct resource_table *rproc_tee_find_loaded_rsc_table(struct rproc *rproc,
+						       const struct firmware *fw);
+int rproc_tee_start(struct rproc *rproc);
+int rproc_tee_stop(struct rproc *rproc);
+#else
+
+static inline struct device *rproc_tee_get_device(const struct device_node *tee_np)
+{
+	return ERR_PTR(-ENODEV);
+}
+
+static inline int rproc_tee_open_session(struct rproc *rproc,
+					 const struct of_phandle_args *tee_phandle)
+{
+	/* This shouldn't be possible */
+	WARN_ON(1);
+
+	return -ENODEV;
+}
+
+static inline int rproc_tee_close_session(struct rproc *rproc)
+{
+	/* This shouldn't be possible */
+	WARN_ON(1);
+
+	return 0;
+}
+
+static inline int rproc_tee_parse_fw(struct rproc *rproc, const struct firmware *fw)
+{
+	/* This shouldn't be possible */
+	WARN_ON(1);
+
+	return 0;
+}
+
+static inline int rproc_tee_load_fw(struct rproc *rproc, const struct firmware *fw)
+{
+	/* This shouldn't be possible */
+	WARN_ON(1);
+
+	return 0;
+}
+
+static inline int rproc_tee_start(struct rproc *rproc)
+{
+	/* This shouldn't be possible */
+	WARN_ON(1);
+
+	return 0;
+}
+
+static inline int rproc_tee_stop(struct rproc *rproc)
+{
+	/* This shouldn't be possible */
+	WARN_ON(1);
+
+	return 0;
+}
+
+static inline void rproc_tee_release_fw(struct rproc *rproc)
+{
+	/* This shouldn't be possible */
+	WARN_ON(1);
+}
+
+static inline struct resource_table *
+rproc_tee_find_loaded_rsc_table(struct rproc *rproc, const struct firmware *fw)
+{
+	/* This shouldn't be possible */
+	WARN_ON(1);
+
+	return NULL;
+}
+#endif /* CONFIG_REMOTEPROC_TEE */
+#endif /* REMOTEPROC_TEE_H */

-- 
2.43.0

