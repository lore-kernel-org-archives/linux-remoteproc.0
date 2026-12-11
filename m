Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997158;
	b=fqDnx0reEiZw51e1xXvvNOz184/mi2u3ZwlJtm85KwY08VYmndep6RLlWdWpFvFmOGDy
	 Z7LzwlpjXzcsi4vSx156l3/Boh1dDr4gesbR97ysA/X2vcmfWgI72gCiMnefquq2fN7fD
	 4phXGIs5SqoRqp19diFrgHcONC0mjFsOH1MhocY0SrB4iF8rtqC3p4mUNG2lEFBsJr+vq
	 1S7/5JuzvXi/K5t6g5/HKIjT7YPl6xD66KS3gXASdsEYBrnEsIHU1l9TgyHzwkWvov8Qb
	 ln18D9N5d/WLaWxrlxw/e3z/iYC13yBYZyLhcIImKgSQf6/1TKVkjDLAMh4sglNLduQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997158;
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
	bh=l5OraI3rFoR0yOMuzSuVYsp9J2xCdE5xIlDInSrXvyg=;
	b=pqZKqzZPd+Ffpo/GAEC+8sSP+DLAMay45RZRiNF/XoRtiZ/O9FnX53vvQM82W34XXj58
	 mUp8gT6Eijy3biq3sWcJwtYr9Gc6Twq1EzOUtGcldxmRW32iBy1Si8b3cgqJaz8e7UxU7
	 NMf6xLS+c/AWsIhA1EN/DQKpARE78zgkdgHs+vSNAEIbKn6n+OiFp/tHXAIxdIQybEEMq
	 8o1AT/Y+ZdYVYCvnA13nxx6CUR3It/qTIaqTy2T0FjDHscMyP2OkT9SvLY0FjNpXiYpHO
	 w/ogfzN6Y/tanTy9yISBHi9RVmfNOwIJsDHr2ncniCEz0HRrKfxirVIpbkjqgNprzbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=IZRz1rg1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.46
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013046.outbound.protection.outlook.com [52.101.83.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C72606A31D;
	Fri, 11 Dec 2026 13:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=IZRz1rg1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YdOfxKhGtCKMM/20ROJN9RR8NVXxQQ8IYi7lQzVFuGhj+Nb53KlGd+BAFj6AtPSsMYVxdYR0ACDxWbHhZwqxmzcA3X+CCloU08I2JMGQwVq6uImJdG1wnz47FLQK032iLKvpVNDvJ5lXst2V4aQcq3XtdpLmdSDxPbrtBl0bgvRdJitMQBudr6+e2BWzd925zjwGVny2mLEl5EninqIqIbrHgDMjqPuhpHK1tI9kdFx77+qCrq7iZvEzJ/BC5SDSAwYJHfk5rqx7HJWxgEgv77tN5FgyKrVJrtrne6ynLPnp9mcaYQenAHEsiEQwOONCwpNYtQkUarZwoxONRgB8wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l5OraI3rFoR0yOMuzSuVYsp9J2xCdE5xIlDInSrXvyg=;
 b=Fd+TXF0d8RfjGdZV04nc15L8OcEJcTXeFUTjutxqZnuczibrHx+w8BaBfbPcdSrJAIz6C6esiHPl8wrt0zBy9fCxQFsD6PlSFo4rN1Dv7p4vvIezcwh2c8OOq6xIM0j2D7iuEugN67GYyAM8KcpC+Sz78MBuxe4yodnpZxWiXp0UU4miQL4piY8y5hnwMI/vnUKgPmY8LOfVjEyMRmBXjnMleVaX9RTqs1Co6I1cK0O2paJaQqlDFy+NNfSE0khPhCA4xKiYIMDrzW7Fy43eECn9KHSj70VRQkjvevtMv41Kqb/ieOkvmsq+4yvDgiqbqf0Z7pVkOI6XooJPejGnbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l5OraI3rFoR0yOMuzSuVYsp9J2xCdE5xIlDInSrXvyg=;
 b=IZRz1rg1wcmZdu0Meup0EFbKMGLKR+DBupGv5uP2duyNBRhKrxlWhT/bHw9SzekPaEK0JhOBFI3vDvCjb0xlntAjqUpcRZ/FffYldWlcTii0Pk1yHtaWQr3OnVlchwgU29/R3LLI9Gmg8THtm7zp5PpLSCTC5IJgQaNgTxHcY7mUckweqvZBwWC3nfdoaMRBTO184DlCc/spYp0HSH+1D1xf3wf2dsoqobVmOYpLkfodWuQ8TYkoFwblEYUcqC2SbAsdYiT0lohEY3Wli4vTkAVB6SFDtxdFB6H5Xy4kOCoirXV1/+g2dRNUUfLT7TVltyU1+BYaxu9l6sJRDSvDSg==
Received: from DU2PR04CA0255.eurprd04.prod.outlook.com (2603:10a6:10:28e::20)
 by PA1PR10MB8972.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:448::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:52:05 +0000
Received: from DU2PEPF00028D09.eurprd03.prod.outlook.com
 (2603:10a6:10:28e:cafe::2) by DU2PR04CA0255.outlook.office365.com
 (2603:10a6:10:28e::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 13:52:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D09.mail.protection.outlook.com (10.167.242.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:52:05 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:53:16 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:52:04 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Fri, 11 Dec 2026 14:51:55 +0100
Subject: [PATCH v24 5/6] remoteproc: stm32: Create sub-functions to request
 shutdown and release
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
Message-ID: <20261211-rproc_tee_v23-b4-v24-5-d447103b16aa@foss.st.com>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
To: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>
CC: <linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D09:EE_|PA1PR10MB8972:EE_
X-MS-Office365-Filtering-Correlation-Id: 22d18c59-9cca-4b38-fb80-08df578df0da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|82310400026|23010399003|921020|10067099003|261028144727099003|261026140227099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261022105027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	uuol8Xk6HITKd9OjcT9OxVMK6/pf4UepvD1XyU+uRUHWROQwBtWFfiAYercAeUdO7ej/l1bFLGwaqTT8F1uH6rBgBUzY3qg1yWMYfemj8wBi2WoNw4FQkCkd8djL8XI+TmGGsc8j94kdlepylaBK+hwewLIuX1SAvjfkHJd2Bz8CcK0mro+Urhj8Rlz9YaytVf8vS/JMR0Q5HNLIztJTyj5eHRW65GT5Z4bYoBO7IuWPP2IGhz22tUnkio18U3pf9wMk3tKjzEqbRPCTZZZdDGkGLLnXUGILZ8FtgXN33dTngtkc/rEhN4ms6ow4dmSgXeJuQkmAk/MOsylz5QqldJhOBtWXJcGtjkzzQ0JVTAxkovmHyaexMQnO5mQTMnx5uulT8p8HpNVSQjf1qfiFj2T06TtsgfPku5YTxBw2JsUiMO07chmf859Qk/bEH0qP2bp0iayaHDsYPLOmRwyyx6FsD2RrL+0XXjMni1VziQOtN4BwQz5l33UI7P8R61jUDDDpbJld7pr73FXSapbyIrLSeuboV1mq7FAf7z+5/I2v3A+sZwDBvVmI+aVx0jRqPubYHsZ8rmAY2aeYCzEc9RdakvLWA6Ou6+0DC62Psdc77IpHnOr4T3biG4XhyUj/U169oVMHiACskgxBaO3JXMoLofTGwXbZeo03VPJonlnTP8B9TkOQOQaCmiB8A/caKfzbSbIfEHXfGnJ0+TvEIlVFUlgffRw6HsuQnpGUI0Fh3jR2hEoWqZ65fiTO9rk5
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(82310400026)(23010399003)(921020)(10067099003)(261028144727099003)(261026140227099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	b8d47Ft/1bTWdBc89AOBxXe23J+loLmndTG/OnmaAQ4t8SF1leBDuCo9pyw5SbwWJEF0HEK2wRizOmBVoiyfxjspwfj1eJLmgqCQBkQ31vfNdbpdsSAZgbxrTLY7JUWpR5W5P91PJUIiWHY7xfTS035EnP1o9Lon6fns/ogd9oAwNKfG9lrWRqSynqaY5zB32k0aV7pzGK6JvRclRaVj5/eYM+kStML5zWGiF00qLTOE6ahi+Ted+5p2HeLgGKNM8cGhtTG3/qFkZ3qyeEI8WMkeThRRNppHldhTqC9byzpSPsTCc2k0Y0AmbxA9ef5PWgd7uykXTycnFdxjVxzRYb7juWdMeYq4i0WQTGvuQX0i7Opg+0LXuNTOOO2ot7DG3hz8FPHwGN2zvf1hIaZVGxQEiy+gOfQ/pRHdJYR3YhnlU6Yw6Z41hlEaTcLEHEfG
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:52:05.1666
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 22d18c59-9cca-4b38-fb80-08df578df0da
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D09.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8972

To prepare for the support of TEE remoteproc, create sub-functions
that can be used in both cases, with and without remoteproc TEE support.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
 drivers/remoteproc/stm32_rproc.c | 82 ++++++++++++++++++++++++----------------
 1 file changed, 49 insertions(+), 33 deletions(-)

diff --git a/drivers/remoteproc/stm32_rproc.c b/drivers/remoteproc/stm32_rproc.c
index 1443a4013d6c..6edf9a99e7d3 100644
--- a/drivers/remoteproc/stm32_rproc.c
+++ b/drivers/remoteproc/stm32_rproc.c
@@ -180,6 +180,52 @@ static int stm32_rproc_mbox_idx(struct rproc *rproc, const unsigned char *name)
 	return -EINVAL;
 }
 
+static void stm32_rproc_request_shutdown(struct rproc *rproc)
+{
+	struct stm32_rproc *ddata = rproc->priv;
+	int err, idx;
+
+	/* Request shutdown of the remote processor */
+	if (rproc->state != RPROC_OFFLINE && rproc->state != RPROC_CRASHED) {
+		idx = stm32_rproc_mbox_idx(rproc, STM32_MBX_SHUTDOWN);
+		if (idx >= 0 && ddata->mb[idx].chan) {
+			err = mbox_send_message(ddata->mb[idx].chan, "detach");
+			if (err < 0)
+				dev_warn(&rproc->dev, "warning: remote FW shutdown without ack\n");
+		}
+	}
+}
+
+static int stm32_rproc_release(struct rproc *rproc)
+{
+	struct stm32_rproc *ddata = rproc->priv;
+	int err = 0;
+
+	/* To allow platform Standby power mode, set remote proc Deep Sleep */
+	if (ddata->pdds.map) {
+		err = regmap_update_bits(ddata->pdds.map, ddata->pdds.reg,
+					 ddata->pdds.mask, 1);
+		if (err) {
+			dev_err(&rproc->dev, "failed to set pdds\n");
+			return err;
+		}
+	}
+
+	/* Update coprocessor state to OFF if available */
+	if (ddata->m4_state.map) {
+		err = regmap_update_bits(ddata->m4_state.map,
+					 ddata->m4_state.reg,
+					 ddata->m4_state.mask,
+					 M4_STATE_OFF);
+		if (err) {
+			dev_err(&rproc->dev, "failed to set copro state\n");
+			return err;
+		}
+	}
+
+	return 0;
+}
+
 static int stm32_rproc_prepare(struct rproc *rproc)
 {
 	struct device *dev = rproc->dev.parent;
@@ -481,17 +527,9 @@ static int stm32_rproc_detach(struct rproc *rproc)
 static int stm32_rproc_stop(struct rproc *rproc)
 {
 	struct stm32_rproc *ddata = rproc->priv;
-	int err, idx;
+	int err;
 
-	/* request shutdown of the remote processor */
-	if (rproc->state != RPROC_OFFLINE && rproc->state != RPROC_CRASHED) {
-		idx = stm32_rproc_mbox_idx(rproc, STM32_MBX_SHUTDOWN);
-		if (idx >= 0 && ddata->mb[idx].chan) {
-			err = mbox_send_message(ddata->mb[idx].chan, "detach");
-			if (err < 0)
-				dev_warn(&rproc->dev, "warning: remote FW shutdown without ack\n");
-		}
-	}
+	stm32_rproc_request_shutdown(rproc);
 
 	err = stm32_rproc_set_hold_boot(rproc, true);
 	if (err)
@@ -503,29 +541,7 @@ static int stm32_rproc_stop(struct rproc *rproc)
 		return err;
 	}
 
-	/* to allow platform Standby power mode, set remote proc Deep Sleep */
-	if (ddata->pdds.map) {
-		err = regmap_update_bits(ddata->pdds.map, ddata->pdds.reg,
-					 ddata->pdds.mask, 1);
-		if (err) {
-			dev_err(&rproc->dev, "failed to set pdds\n");
-			return err;
-		}
-	}
-
-	/* update coprocessor state to OFF if available */
-	if (ddata->m4_state.map) {
-		err = regmap_update_bits(ddata->m4_state.map,
-					 ddata->m4_state.reg,
-					 ddata->m4_state.mask,
-					 M4_STATE_OFF);
-		if (err) {
-			dev_err(&rproc->dev, "failed to set copro state\n");
-			return err;
-		}
-	}
-
-	return 0;
+	return stm32_rproc_release(rproc);
 }
 
 static void stm32_rproc_kick(struct rproc *rproc, int vqid)

-- 
2.43.0

