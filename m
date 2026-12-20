Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760877;
	b=XtTXmv50T6Zub3ybvPkWhLlMynUlWCOBiuN3HFOEE5DLB2CBixR7E4DsChNhYi3pGBle
	 mUJtqGDZ+r1TVv7tnAFKJznD1w4tUnp0AC/t6gWnf/1+RXwe577Hsr/ygyPKvlFg8OLJo
	 iDpsaztaQmWd1tGLB798acDGFCaUbOVIVzZGXBs5iIC2ClWVRRhpG8UAC2oPnAN/Sa/2Y
	 P1wNmY6iHy7BrAbGAv8vsYQ8SevB2qdK6GYIVZzYiYtVEe6ZMgmGqWHG8vrelZSDSsiZu
	 somSEaYoWX5mFjJsf8vNBSWamKE1BvyyyxXQcanRoDlTc6mrIi4jdBDEstJT27Z2KNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760877;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=dRYbPn2csXLM8vzhnzpynlaMaIpi9GSwsvyjnWRkRC0=;
	b=Lt/0iPHbgi+bXN4HOLALvLv+zPGrsdALTq63Yr6zi1fj8lT9uYiWVoDXBmqqAk9GrT2N
	 3qubOo3fuLdV6GLkyO3wRPaBRXuu+C/KNITpAbrcPDnfAwSna9w4uujeau9D7hx1Zswo7
	 Q9Bs4iuLdoClfJPQ2FMJ8QN6EQldKMAJM/nEwKnzFGtK6jbizagYFeGlvo75R/x41C4M2
	 kCPah9mMfIsIk8nUGGbCMJMYki8hkhchNNzRaSiWtHlDaI3V5A0/qtgKiaG9QgSaN2a5s
	 AzeloJskDR/IgYKLXF7Xpmt3+2XN2xdGTt8AvjS+Sex/LwAex+iW//AcNeMubQG16FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=R3GXIwzB;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD4160A5BCB;
	Sun, 20 Dec 2026 10:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD4160A5BCB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=R3GXIwzB
X-UUID: 48dd485efc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=dRYbPn2csXLM8vzhnzpynlaMaIpi9GSwsvyjnWRkRC0=;
	b=R3GXIwzB5ey9zK2qiWXVrzw44ot93MYlTgeJydbqvcSmVKZT7kpPmeWQJLAvrJ2WHrMMkXIgD4bBuGvbhG0okdqHF3bz3kDRXQeQKKy3qRbmRQffovSKNs99rN/pjG+Rp4fligOenPf6mIFt3rRSoZOtyFtGKPQNHaQRsVvyolk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:88aa2db3-e68a-4b60-acf4-d03f5c1f51f2,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:1,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-24
X-CID-META: VersionHash:d36851b,CLOUDID:6b172b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 48dd485efc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1504629029; Sun, 20 Dec 2026 18:01:11 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:10 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:08 +0800
From: Kyrie Wu <kyrie.wu@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Sakari Ailus
	<sakari.ailus@linux.intel.com>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen
	<andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>, Houlong Wei
	<houlong.wei@mediatek.com>, Nathan Chancellor <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, Kyrie Wu <kyrie.wu@mediatek.com>, "Hans
 Verkuil" <hverkuil+cisco@kernel.org>, Sebastian Fricke
	<sebastian.fricke@collabora.com>, Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>, Haoxiang Li
	<lihaoxiang@isrc.iscas.ac.cn>, Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Alexandre Courbot
	<acourbot@chromium.org>, Xiaoyong Lu <xiaoyong.lu@mediatek.com>, George Sun
	<george.sun@mediatek.com>, <linux-remoteproc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-media@vger.kernel.org>,
	<llvm@lists.linux.dev>
Subject: [PATCH 22/34] media: mediatek: vpu: synchronize IPI and watchdog unregister
Date: Sun, 20 Dec 2026 18:00:16 +0800
Message-ID: <20261220100028.2627682-23-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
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
X-MTK: N

Allow explicit VPU IPI and watchdog callback unregister and synchronize it
with receive and watchdog callback execution. Registration currently
rejects NULL callbacks and teardown cannot stop callbacks from using
released private data.

Use an IRQ-safe lock for IPI callbacks and the existing VPU mutex for
watchdog callbacks. Reject invalid callback IDs, including negative receive
IDs, and initialize the IPI lock before interrupt registration.

Fixes: 3003a180ef6b ("[media] VPU: mediatek: support Mediatek VPU")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 drivers/media/platform/mediatek/vpu/mtk_vpu.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/mediatek/vpu/mtk_vpu.c b/drivers/media/platform/mediatek/vpu/mtk_vpu.c
index 5db903c28878..c4a9191a25fa 100644
--- a/drivers/media/platform/mediatek/vpu/mtk_vpu.c
+++ b/drivers/media/platform/mediatek/vpu/mtk_vpu.c
@@ -14,6 +14,7 @@
 #include <linux/of_reserved_mem.h>
 #include <linux/platform_device.h>
 #include <linux/sched.h>
+#include <linux/spinlock.h>
 #include <linux/sizes.h>
 #include <linux/dma-mapping.h>
 
@@ -202,6 +203,7 @@ struct share_obj {
  *			processes wake up, they will check the condition
  *			"ipi_id_ack" to run the corresponding action or
  *			go back to sleep.
+ * @ipi_lock: Protects IPI callback registration and lifetime
  * @ipi_id_ack:		The ACKs for registered IPI function sending
  *			interrupt to VPU
  *
@@ -212,6 +214,8 @@ struct mtk_vpu {
 	struct vpu_run run;
 	struct vpu_wdt wdt;
 	struct vpu_ipi_desc ipi_desc[IPI_VPU_MAX];
+	/* Protects registered IPI callbacks and their private data. */
+	spinlock_t ipi_lock;
 	struct share_obj __iomem *recv_buf;
 	struct share_obj __iomem *send_buf;
 	struct device *dev;
@@ -290,17 +294,20 @@ int vpu_ipi_register(struct platform_device *pdev,
 {
 	struct mtk_vpu *vpu = platform_get_drvdata(pdev);
 	struct vpu_ipi_desc *ipi_desc;
+	unsigned long flags;
 
 	if (!vpu) {
 		dev_err(&pdev->dev, "vpu device in not ready\n");
 		return -EPROBE_DEFER;
 	}
 
-	if (id < IPI_VPU_MAX && handler) {
+	if ((unsigned int)id < IPI_VPU_MAX) {
 		ipi_desc = vpu->ipi_desc;
+		spin_lock_irqsave(&vpu->ipi_lock, flags);
 		ipi_desc[id].name = name;
 		ipi_desc[id].handler = handler;
 		ipi_desc[id].priv = priv;
+		spin_unlock_irqrestore(&vpu->ipi_lock, flags);
 		return 0;
 	}
 
@@ -401,12 +408,14 @@ static void vpu_wdt_reset_func(struct work_struct *ws)
 	mutex_unlock(&vpu->vpu_mutex);
 	vpu_clock_disable(vpu);
 
+	mutex_lock(&vpu->vpu_mutex);
 	for (index = 0; index < VPU_RST_MAX; index++) {
 		if (handler[index].reset_func) {
 			handler[index].reset_func(handler[index].priv);
 			dev_dbg(vpu->dev, "wdt handler func %d\n", index);
 		}
 	}
+	mutex_unlock(&vpu->vpu_mutex);
 }
 
 int vpu_wdt_reg_handler(struct platform_device *pdev,
@@ -423,7 +432,7 @@ int vpu_wdt_reg_handler(struct platform_device *pdev,
 
 	handler = vpu->wdt.handler;
 
-	if (id < VPU_RST_MAX && wdt_reset) {
+	if ((unsigned int)id < VPU_RST_MAX) {
 		dev_dbg(vpu->dev, "wdt register id %d\n", id);
 		mutex_lock(&vpu->vpu_mutex);
 		handler[id].reset_func = wdt_reset;
@@ -746,9 +755,11 @@ static void vpu_ipi_handler(struct mtk_vpu *vpu)
 	struct vpu_ipi_desc *ipi_desc = vpu->ipi_desc;
 	unsigned char data[SHARE_BUF_SIZE];
 	s32 id = readl(&rcv_obj->id);
+	unsigned long flags;
 
 	memcpy_fromio(data, rcv_obj->share_buf, sizeof(data));
-	if (id < IPI_VPU_MAX && ipi_desc[id].handler) {
+	spin_lock_irqsave(&vpu->ipi_lock, flags);
+	if (id >= 0 && id < IPI_VPU_MAX && ipi_desc[id].handler) {
 		ipi_desc[id].handler(data, readl(&rcv_obj->len),
 				     ipi_desc[id].priv);
 		if (id > IPI_VPU_INIT) {
@@ -758,6 +769,7 @@ static void vpu_ipi_handler(struct mtk_vpu *vpu)
 	} else {
 		dev_err(vpu->dev, "No such ipi id = %d\n", id);
 	}
+	spin_unlock_irqrestore(&vpu->ipi_lock, flags);
 }
 
 static int vpu_ipi_init(struct mtk_vpu *vpu)
@@ -822,6 +834,7 @@ static int mtk_vpu_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	vpu->dev = &pdev->dev;
+	spin_lock_init(&vpu->ipi_lock);
 	vpu->reg.tcm = devm_platform_ioremap_resource_byname(pdev, "tcm");
 	if (IS_ERR((__force void *)vpu->reg.tcm))
 		return PTR_ERR((__force void *)vpu->reg.tcm);
