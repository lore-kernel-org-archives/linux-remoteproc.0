Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621351;
	b=EoKiTOF10OU6x1dkpE8vL8B3Eq1jBhpHYM3IVUQOh8jG5Vl06LdD4gzbvW2PiR9VrpyC
	 Dks/DNCpkn16g1Acv4GOWeHz6TvViFN9XJ9n1q1n8FGf+vKfErJYuMw36kDy+X2+dVMep
	 OL/+1xbZO5dL+6G/+Y8xm/MtzLGs4H7ok1Ezt/dWKpyuSVOYPL2OYCByFGfo6NTwGCXlY
	 HaSnVxLo8CAl8+ruhyGfkVgK6EuwySoFiNvq26SYEaESDe2JWtHd7DfI1z7nl5tmx6jJT
	 vD36DsF0VfXJdDF3ZmyC6kOtKoezxsoEVznUFGsx1np4Ff6KFiCm/GLj/39IGeOHR7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621351;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0pYBXGT+iw4KQvzIExF/A7ehP4lkavadI94hdEz6RBA=;
	b=R8lk6S55U6w4bo/ajtkcGUDhdTnYdRuExGSgTGfD9Lcqp4s/PyWFfUIpwABFgf5CsAZ0
	 ixcHRNIFSBChT9piQ/b7Ekxfcat2NrDhqF4a80Fxu96L3v1DL48EZnjtZ+hD59NfeZfiF
	 bAueVPBC5xUQ6SbZAjUt3/LOXdIHxuYu1DkxnISZ0+jNnreZSVXGbE1xqUJthNuWcF5qI
	 IuhfYoZvimXsPwG7TsK2qzESWR9xmlHCI4is+AkJ4Et8taaFjZ1oj/qGNhCt1nCxH2S91
	 3oygZzCNGq+SnIHZKfaHOK9vlA1km18k3q3DXNugKwpl4h8wJBgaKXvqGlWIcFQXxEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nQcNyBlS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.18
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012018.outbound.protection.outlook.com [52.101.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7B8606A32D;
	Fri, 18 Dec 2026 19:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nQcNyBlS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ww+rUJ3Ux+0sZUdalpa7acRuhsb1Pk2VmReg0Ld02R4P45CbLdQfg8orrvxxZrtOxVvKoF+9CRQ+jDhupK/sZDCEu/6mO2Pr5eflKAgEUcuQ3kkk8EDuh2WkDzlOKxgFDSYgLx7hAZHl6Yyhnbir3v1iIYVTO7S45HJDJxevAi9I2Qo44TTR7UL6Yzp/ZKW4cp2gE9lM1nOJloSKuRKlrpz/h3fvqHAUzFcWexT3aallD7xHzqfgnwvPQDSSZUqjlxsF8XSVCFV21kdl1Z063uNcqhnQKoipQo2yYhYVR89ct8wssvFqcN/IqQEAXLsjYXJB8RBrn1YvHqb4FfB5jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0pYBXGT+iw4KQvzIExF/A7ehP4lkavadI94hdEz6RBA=;
 b=vqp+FKzW5url550ILBb4a7TgoZEqgQRol29OoK68Q1CmMCHz3y6kJ7OJodNC6ks/E7uOQYQtmKlYW00KyAQ/WhMkvrFC3aUkOpPO9CsWc7mDKDgIfChDxrZf/XYev61r4cLRJHmcHDJXjaJR7NFrLVWqNom35OaIQlAkLWwhdDWlQ77dQc2pKjVeG/STJ0DUZpytPiB+ByVuwdUxDw4RekzM6Hr7wZMcLLlhqnb8pZIM3fJN9pIX5hRs0DtCfFYBdgSIoZnaljB/B/YCYgKk1+db7/crA6GCzIPo/zg66lBQjGIYndSP7EOANa2Tr/XGtt1RUKazzj+NvpOfcbV8Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0pYBXGT+iw4KQvzIExF/A7ehP4lkavadI94hdEz6RBA=;
 b=nQcNyBlS393SiCq21nTEPGucebLvbntrehvMSFGm+0qTqC/gZlgNt1475x/qNvrujrXWC4+y1jDN5IHo2FulS4UzUofTF9tbf33A7+HMtxCGnFvRTieiKpK98VCtb6UZmPNZePjtwbJRWLzDQTAuk7CYTvTf6FQFC9egHDmX7aU=
Received: from PH8PR07CA0044.namprd07.prod.outlook.com (2603:10b6:510:2cf::12)
 by PH0PR12MB7010.namprd12.prod.outlook.com (2603:10b6:510:21c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 19:15:42 +0000
Received: from PH1PEPF00062F27.namprd02.prod.outlook.com
 (2603:10b6:510:2cf:cafe::3a) by PH8PR07CA0044.outlook.office365.com
 (2603:10b6:510:2cf::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 19:15:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F27.mail.protection.outlook.com (10.167.243.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 19:15:42 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 13:15:41 -0600
Received: from xsjblevinsk51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 13:15:40 -0600
From: Ben Levinsky <ben.levinsky@amd.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>, Bjorn Andersson
	<andersson@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, <michal.simek@amd.com>,
	<ben.levinsky@amd.com>, <tanmay.shah@amd.com>,
	<linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v5 2/2] remoteproc: amd_mbv_bram: Add RPMsg support
Date: Fri, 18 Dec 2026 11:15:33 -0800
Message-ID: <20261218191533.2655637-3-ben.levinsky@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218191533.2655637-1-ben.levinsky@amd.com>
References: <20261218191533.2655637-1-ben.levinsky@amd.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F27:EE_|PH0PR12MB7010:EE_
X-MS-Office365-Filtering-Correlation-Id: 350b777d-83f9-4e9c-32e4-08df5d3b4f5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|18002099003|22082099003|261021135927099003|10067099003|261009221727099003|261021133027099003|261021130227099003|261026135527099003|261009221227099003|261021123027099003|261028144727099003|261009223327099003|261026130827099003|261022113327099003|261009223027099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|261009220027099003|261022115727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	LhMJ+DsqTi5gmQQdWWY2pg2X2m6NTLaKL9iJClwzNqpnqgUYamUaxjMAK6xeDcbCHcYWSugUAUlOcrhv0r7zn071IM8t7bCyMGSvBG5DuL4iE869705r87cxXQxHu3HlP5ONPPnoWM0Amy7naG+Ssjz5P0JIjXIHB0KbFyrZFwNijPzARlj1uL6h7zcBv6gQOLgzH+Z1+SIQYoVprTYChiemuL5a23H7JlkrCD9vXWDXA6gWRjc/ZqCRagrORxPhM4aUL7Bt70qSLS66sIBDPlm4L9Sz/Njvm+FIIeb1gm/vHfJO69lYyRX7rnfmtTBnYBIguzdrQf/kTWNC2+sc1b74BmvhEjEyjZL02W3mTRR8pwrocHgNxqHhDmR10pb2VaXgxsjrPrLnZthHprhSzIBY7mQZ5M3Gy4vRL44oTHyNPmRljTsM4RBoC0wOy77N4MA5B/QpHBZK1HTLcHKUbLt46QZAqUlL8C4Gx+OdheDuXRqIMv7e0oVaaWHhihMNpsdLljUxtDWWn+W4wB/dhu/q52upPkuKJW26Uf59OEHmA3EjCZ8jslkzRAiYRPAbT4U6HtE3VhBc0SxsbCQNIzCwfFqBoarw/m5Q/CEX9RnPVHz0ow+Ct/1iRHDI/ezdkPPbI12JrG1S5cxmuuyMUkVZhPC1hnxEarAHxm0go/DyZyQYxP4hu7AdUwH0e9q3xLjCK4TYzr8bePhYBf2ddg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(18002099003)(22082099003)(261021135927099003)(10067099003)(261009221727099003)(261021133027099003)(261021130227099003)(261026135527099003)(261009221227099003)(261021123027099003)(261028144727099003)(261009223327099003)(261026130827099003)(261022113327099003)(261009223027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(261009220027099003)(261022115727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YIMHLjX4XZ+UivcYJeH5gcZ6WFh1EZbVjVejJh3cebdBIR3O/R3JzFLFdQX7CtkZIZaHHD2tFqFD0TduzCSZH1i8LKK6KAi6L9WjaNkv9rGVBa8S11elhZr7pmrZ2GeO+U0bne24kViJZPQV0ZfFQdktr7nWea8DsSgmVWCbDvOUKC2fDSFA1qhDX3gWFg/0CEC0uuoMujyPWqBCHdOY2U+pKgDKH+HlsHW0D/bR67wjhaWCKbFCBkRDVnRP9WE/zVK/xtmh1SSheRduYE9EaULAfGe9kdDSApYcMQvsTfw74vd0i6fKUKKQlrHMpmIL6WmDAi0xGSOF+fTNaZpqb3ERLmv4BVscIpbWzmGZllgczkOSQIok6seTzg3R/eOUWuVK9lgKI+wsOrE5vhKqMTqJq5dDr5Ah0n5iPWUE2dYWnRuG85ZkBsmMp0qsN9Xr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:15:42.4735
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 350b777d-83f9-4e9c-32e4-08df5d3b4f5d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F27.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7010

Use mailbox channels for virtqueue notifications and reserved memory
for the vrings and buffer pool. These resources are optional so the
driver continues to support BRAM-only firmware.

Use a single mailbox client for the two channels and initialize the
persistent notification payloads when setting up the channels. Dispatch
received notifications through a work item because the mailbox receive
callback may run in atomic context and the RPMsg receive path can sleep.

Parse and validate the reserved regions once per prepare. Register the
carveouts only after all entries and coredump segments are ready, and
unwind allocations on failure so a boot retry starts clean.

Depend on MAILBOX because the mailbox client API has no stubs when it
is disabled.

Signed-off-by: Ben Levinsky <ben.levinsky@amd.com>
---
 drivers/remoteproc/Kconfig              |   1 +
 drivers/remoteproc/amd_mbv_bram_rproc.c | 308 +++++++++++++++++++++++-
 2 files changed, 306 insertions(+), 3 deletions(-)

diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
index 70dec8c3fe4e..6afccca52172 100644
--- a/drivers/remoteproc/Kconfig
+++ b/drivers/remoteproc/Kconfig
@@ -26,6 +26,7 @@ config REMOTEPROC_CDEV
 config AMD_MBV_BRAM_REMOTEPROC
 	tristate "AMD MicroBlaze/V BRAM-based remoteproc support"
 	depends on OF && COMMON_CLK && (GPIOLIB || COMPILE_TEST)
+	depends on MAILBOX
 	help
 	  Say y or m here to support a MicroBlaze/V BRAM-based remote
 	  processor managed through the remoteproc framework.
diff --git a/drivers/remoteproc/amd_mbv_bram_rproc.c b/drivers/remoteproc/amd_mbv_bram_rproc.c
index e4a103cf8455..5338aba4fa20 100644
--- a/drivers/remoteproc/amd_mbv_bram_rproc.c
+++ b/drivers/remoteproc/amd_mbv_bram_rproc.c
@@ -15,33 +15,298 @@
  * Reset is controlled via GPIO connected to Processor System Reset IP.
  */
 
+#include <linux/bitmap.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/gpio/consumer.h>
+#include <linux/mailbox/zynqmp-ipi-message.h>
+#include <linux/mailbox_client.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
+#include <linux/of_reserved_mem.h>
 #include <linux/platform_device.h>
 #include <linux/remoteproc.h>
+#include <linux/workqueue.h>
 
 #include "remoteproc_internal.h"
 
+/* Driver storage limit for notify IDs, carried as 32-bit mailbox words. */
+#define AMD_BRAM_RPROC_NUM_NOTIFY_IDS	256
+
 /**
  * struct amd_bram_rproc - AMD MicroBlaze/V BRAM-based remoteproc private data
  * @dev: device pointer
  * @reset: GPIO descriptor for reset control (active-low)
  * @clk: processor clock
+ * @rproc: remote processor instance
+ * @client: shared mailbox client for TX and RX
+ * @tx_chan: transmit mailbox channel
+ * @rx_chan: receive mailbox channel
+ * @notify_msgs: persistent mailbox payload storage indexed by notify ID
+ * @pending_notify_ids: notifications awaiting process-context dispatch
+ * @rx_work: work item that dispatches received virtqueue notifications
  */
 struct amd_bram_rproc {
 	struct device *dev;
 	struct gpio_desc *reset;
 	struct clk *clk;
+	struct rproc *rproc;
+	struct mbox_client client;
+	struct mbox_chan *tx_chan;
+	struct mbox_chan *rx_chan;
+	struct zynqmp_ipi_message *notify_msgs[AMD_BRAM_RPROC_NUM_NOTIFY_IDS];
+	DECLARE_BITMAP(pending_notify_ids, AMD_BRAM_RPROC_NUM_NOTIFY_IDS);
+	struct work_struct rx_work;
 };
 
-static int amd_bram_rproc_prepare(struct rproc *rproc)
+/**
+ * amd_bram_rproc_dispatch_notifications() - Dispatch queued notify IDs
+ * @work: receive work item
+ *
+ * The bitmap coalesces repeated notifications for the same ID. Dispatch in
+ * process context because a virtqueue callback can sleep.
+ */
+static void amd_bram_rproc_dispatch_notifications(struct work_struct *work)
+{
+	struct amd_bram_rproc *priv =
+		container_of(work, struct amd_bram_rproc, rx_work);
+	unsigned long notifyid;
+
+	for_each_set_bit(notifyid, priv->pending_notify_ids,
+			 AMD_BRAM_RPROC_NUM_NOTIFY_IDS) {
+		clear_bit(notifyid, priv->pending_notify_ids);
+		if (rproc_vq_interrupt(priv->rproc, notifyid) == IRQ_NONE)
+			dev_dbg(priv->dev, "no virtqueue for notifyid %lu\n",
+				notifyid);
+	}
+}
+
+/**
+ * amd_bram_rproc_rx_callback() - Queue notify IDs from a mailbox message
+ * @client: shared mailbox client
+ * @msg: mailbox payload, valid until this callback returns
+ *
+ * Each payload word carries one 32-bit notify ID. The callback may run in
+ * atomic context, so record the IDs and defer virtqueue dispatch to work.
+ */
+static void amd_bram_rproc_rx_callback(struct mbox_client *client, void *msg)
+{
+	struct amd_bram_rproc *priv =
+		container_of(client, struct amd_bram_rproc, client);
+	struct zynqmp_ipi_message *mb_msg = msg;
+	size_t offset;
+	u32 notifyid;
+
+	if (!msg) {
+		dev_warn_ratelimited(priv->dev,
+				     "received mailbox notification without data\n");
+		return;
+	}
+
+	if (!mb_msg->len || mb_msg->len % sizeof(u32)) {
+		dev_warn_ratelimited(priv->dev,
+				     "malformed mailbox notification: %zu bytes\n",
+				     mb_msg->len);
+		return;
+	}
+
+	for (offset = 0; offset < mb_msg->len; offset += sizeof(u32)) {
+		memcpy(&notifyid, &mb_msg->data[offset], sizeof(notifyid));
+		if (notifyid >= AMD_BRAM_RPROC_NUM_NOTIFY_IDS) {
+			dev_warn_ratelimited(priv->dev, "invalid notify id %u\n",
+					     notifyid);
+			continue;
+		}
+
+		set_bit(notifyid, priv->pending_notify_ids);
+	}
+
+	schedule_work(&priv->rx_work);
+}
+
+/**
+ * amd_bram_rproc_kick() - Notify the remote of a virtqueue update
+ * @rproc: remote processor instance
+ * @vqid: remoteproc notify ID for the virtqueue
+ *
+ * Order vring writes before submitting the persistent mailbox payload,
+ * which the mailbox core may send after this callback returns.
+ */
+static void amd_bram_rproc_kick(struct rproc *rproc, int vqid)
 {
 	struct amd_bram_rproc *priv = rproc->priv;
+	int ret;
+
+	if (!priv->tx_chan) {
+		dev_warn_ratelimited(priv->dev,
+				     "cannot kick vq%d: no TX mailbox\n", vqid);
+		return;
+	}
+
+	if (vqid < 0 || vqid >= AMD_BRAM_RPROC_NUM_NOTIFY_IDS) {
+		dev_err_ratelimited(priv->dev, "invalid notify id %d\n", vqid);
+		return;
+	}
+
+	/* Make vring writes visible before the mailbox doorbell. */
+	wmb();
+	ret = mbox_send_message(priv->tx_chan, priv->notify_msgs[vqid]);
+	if (ret < 0)
+		dev_err_ratelimited(priv->dev, "failed to kick vq%d: %d\n",
+				    vqid, ret);
+}
+
+/**
+ * amd_bram_rproc_release_mboxes() - Release the virtqueue mailbox channels
+ * @data: BRAM remote processor state
+ *
+ * Shut down RX before draining work so no callback can queue more work.
+ * Keep TX available until any running receive work has finished kicking queues.
+ */
+static void amd_bram_rproc_release_mboxes(void *data)
+{
+	struct amd_bram_rproc *priv = data;
+
+	mbox_free_channel(priv->rx_chan);
+	priv->rx_chan = NULL;
+	cancel_work_sync(&priv->rx_work);
+	mbox_free_channel(priv->tx_chan);
+	priv->tx_chan = NULL;
+}
+
+/**
+ * amd_bram_rproc_request_mboxes() - Set up optional virtqueue notifications
+ * @priv: BRAM remote processor state
+ *
+ * Initialize the payloads before either channel can be used. The mailbox
+ * core queues pointers, so the payload for each notify ID stays valid and
+ * immutable for the lifetime of the channels.
+ *
+ * Return: 0 on success or if no mailboxes are described, or a negative errno.
+ */
+static int amd_bram_rproc_request_mboxes(struct amd_bram_rproc *priv)
+{
+	struct zynqmp_ipi_message *msg;
+	struct mbox_chan *chan;
+	u32 notifyid;
+	int ret;
+
+	if (!of_property_present(priv->dev->of_node, "mboxes"))
+		return 0;
+
+	INIT_WORK(&priv->rx_work, amd_bram_rproc_dispatch_notifications);
+	priv->client.dev = priv->dev;
+	priv->client.rx_callback = amd_bram_rproc_rx_callback;
+	for (notifyid = 0; notifyid < AMD_BRAM_RPROC_NUM_NOTIFY_IDS; notifyid++) {
+		msg = devm_kzalloc(priv->dev, struct_size(msg, data, sizeof(notifyid)),
+				   GFP_KERNEL);
+		if (!msg)
+			return -ENOMEM;
+
+		msg->len = sizeof(notifyid);
+		memcpy(msg->data, &notifyid, sizeof(notifyid));
+		priv->notify_msgs[notifyid] = msg;
+	}
+
+	chan = mbox_request_channel_byname(&priv->client, "tx");
+	if (IS_ERR(chan))
+		return dev_err_probe(priv->dev, PTR_ERR(chan),
+				     "failed to request tx mailbox\n");
+	priv->tx_chan = chan;
+
+	chan = mbox_request_channel_byname(&priv->client, "rx");
+	if (IS_ERR(chan)) {
+		ret = PTR_ERR(chan);
+		amd_bram_rproc_release_mboxes(priv);
+		return dev_err_probe(priv->dev, ret,
+				     "failed to request rx mailbox\n");
+	}
+	priv->rx_chan = chan;
+
+	/* Register before devm_rproc_add() so remoteproc shuts down first. */
+	return devm_add_action_or_reset(priv->dev, amd_bram_rproc_release_mboxes,
+					priv);
+}
+
+/**
+ * amd_bram_rproc_stage_reserved_mem() - Prepare entries for DT memory regions
+ * @priv: BRAM remote processor state
+ * @carveouts: temporary list that owns the entries until prepare succeeds
+ *
+ * Return: 0 on success or a negative errno. The caller frees any entries
+ * already linked to @carveouts on failure.
+ */
+static int amd_bram_rproc_stage_reserved_mem(struct amd_bram_rproc *priv,
+					     struct list_head *carveouts)
+{
+	struct device_node *np = priv->dev->of_node;
 	struct rproc_mem_entry *mem;
+	int count, ret, i;
+
+	if (!of_property_present(np, "memory-region"))
+		return 0;
+
+	count = of_reserved_mem_region_count(np);
+	if (count < 0)
+		return count;
+
+	for (i = 0; i < count; i++) {
+		struct resource res;
+		const char *name;
+
+		ret = of_property_read_string_index(np, "memory-region-names",
+						    i, &name);
+		if (ret)
+			return dev_err_probe(priv->dev, ret,
+					     "failed to read memory-region name %d\n", i);
+
+		ret = of_reserved_mem_region_to_resource(np, i, &res);
+		if (ret)
+			return dev_err_probe(priv->dev, ret,
+					     "failed to parse memory-region %d\n", i);
+
+		/* The remote uses the physical address as device address. */
+		if (res.end > U32_MAX)
+			return dev_err_probe(priv->dev, -EINVAL,
+					     "memory-region %d %pR is above 4 GiB\n",
+					     i, &res);
+
+		if (!strcmp(name, "vdev0buffer"))
+			mem = rproc_of_resm_mem_entry_init(priv->dev, i,
+							   resource_size(&res),
+							   res.start, "%s", name);
+		else
+			mem = rproc_mem_entry_init(priv->dev, NULL,
+						   (dma_addr_t)res.start,
+						   resource_size(&res), res.start,
+						   rproc_mem_entry_ioremap_wc,
+						   rproc_mem_entry_iounmap,
+						   "%s", name);
+		if (!mem)
+			return -ENOMEM;
+
+		list_add_tail(&mem->node, carveouts);
+		dev_dbg(priv->dev, "reserved memory carveout %pR\n", &res);
+	}
+
+	return 0;
+}
+
+/**
+ * amd_bram_rproc_prepare() - Register BRAM and optional RPMsg memory
+ * @rproc: remote processor instance
+ *
+ * The core skips resource cleanup on prepare failure. Publish the
+ * carveouts only after all entries and coredump segments are ready.
+ *
+ * Return: 0 on success or a negative errno.
+ */
+static int amd_bram_rproc_prepare(struct rproc *rproc)
+{
+	LIST_HEAD(carveouts);
+	struct amd_bram_rproc *priv = rproc->priv;
+	struct rproc_mem_entry *mem, *tmp;
 	struct resource res;
 	u64 da, size;
 	int ret;
@@ -76,10 +341,36 @@ static int amd_bram_rproc_prepare(struct rproc *rproc)
 	if (!mem)
 		return -ENOMEM;
 
-	rproc_add_carveout(rproc, mem);
-	rproc_coredump_add_segment(rproc, da, resource_size(&res));
+	list_add_tail(&mem->node, &carveouts);
+
+	ret = amd_bram_rproc_stage_reserved_mem(priv, &carveouts);
+	if (ret)
+		goto free_carveouts;
+
+	list_for_each_entry(mem, &carveouts, node) {
+		/* The virtio DMA pool has no remoteproc CPU mapping. */
+		if (mem->of_resm_idx != -1)
+			continue;
+
+		ret = rproc_coredump_add_segment(rproc, mem->da, mem->len);
+		if (ret)
+			goto free_segments;
+	}
 
+	list_for_each_entry_safe(mem, tmp, &carveouts, node) {
+		list_del(&mem->node);
+		rproc_add_carveout(rproc, mem);
+	}
 	return 0;
+
+free_segments:
+	rproc_coredump_cleanup(rproc);
+free_carveouts:
+	list_for_each_entry_safe(mem, tmp, &carveouts, node) {
+		list_del(&mem->node);
+		kfree(mem);
+	}
+	return ret;
 }
 
 static int amd_bram_rproc_start(struct rproc *rproc)
@@ -116,6 +407,10 @@ static int amd_bram_rproc_stop(struct rproc *rproc)
 		dev_err(priv->dev, "failed to assert reset: %d\n", ret);
 		return ret;
 	}
+	if (priv->rx_chan) {
+		cancel_work_sync(&priv->rx_work);
+		bitmap_zero(priv->pending_notify_ids, AMD_BRAM_RPROC_NUM_NOTIFY_IDS);
+	}
 
 	/* Disable clock after asserting reset */
 	clk_disable_unprepare(priv->clk);
@@ -139,6 +434,8 @@ static const struct rproc_ops amd_bram_rproc_ops = {
 	.sanity_check	= rproc_elf_sanity_check,
 	.get_boot_addr	= rproc_elf_get_boot_addr,
 	.parse_fw	= amd_bram_rproc_parse_fw,
+	.find_loaded_rsc_table = rproc_elf_find_loaded_rsc_table,
+	.kick		= amd_bram_rproc_kick,
 };
 
 static int amd_bram_rproc_probe(struct platform_device *pdev)
@@ -161,6 +458,7 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
 
 	priv = rproc->priv;
 	priv->dev = dev;
+	priv->rproc = rproc;
 
 	/* Get the processor clock */
 	priv->clk = devm_clk_get(dev, NULL);
@@ -178,6 +476,10 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset),
 				     "failed to get reset gpio\n");
 
+	ret = amd_bram_rproc_request_mboxes(priv);
+	if (ret)
+		return ret;
+
 	rproc->auto_boot = false;
 
 	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
-- 
2.34.1

