Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760875;
	b=hA6F9GVrcymZ3VZzBZdVWPI5SKiRajBxWiZZ1De3cz81VzN76Z6S/YYz5U0nJv5IPF4K
	 Nqe/svg23/ciurXr5ut7+oFIeHv0Zqfp9uVrmC4ItFZsWnaUbx3KChv+xWzGIf8SsFl32
	 AOL8idBZqlP3FVK4KT2Fxypm1j/MtHAzKqFSocysNznevJDxi+5v1saiMn6OoBixNd8N2
	 PJijRSh36/WKt89MJ2GOsK++qi1frDA/vOnhpmmiCk/vEiW2NGK/uhfwP+VZIPaMC9IR+
	 z2yJT0h48293wh3b4ydX1Pi9oprQzhQ1wwDeFrzOMicNfbWpGk2bot6Rt3rB8b3PUVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760875;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=iE5Rcq1b/OvmPm1MKhrJoF5JEB32vdpCk+ETYvIdJZM=;
	b=k0zwiqyx0yGIdfcOtsWQU3pVJuP2A3Gp76c5pgn0dSc3HpWdFfAbyvCOhFve1JgukZOA
	 uUdgkXidXjgNj2UAokvhAepFUiMdMqxVFDZh4l0TZrJXuHrxob7v79zOejHmbyBsosetx
	 HZ5fpGpzR3FDLp0Ujjh6Efw5Ld4goTZ+NLSEKd5m9RKLPBp+PlmQCTwyxt3CtAxankvG1
	 wKa6+dS8VGIZ91ewOzIKvo7CvqaSOzQ0eE33hMdN5UX4LwHUaBHQBVXBSLpXkdabIu28s
	 rFTQ9ulZlpNAdXNJ2VRS/Iqn1bxVeXR+J3GTbBlqW2KTYZ9kYPqJiKsbqlVCtCCfEbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=I5OHRNNx;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F84606A6A4;
	Sun, 20 Dec 2026 10:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F84606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=I5OHRNNx
X-UUID: 47904bccfc5c11f1b9cf3d4034dccee2-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=iE5Rcq1b/OvmPm1MKhrJoF5JEB32vdpCk+ETYvIdJZM=;
	b=I5OHRNNxj9js5DvW2YqJ9aJJ1pWpQsmX0gUDthq/YCUgBxlOLevgLog3OJpymeRA8KAGVRbi1Je57s6c2ualRDtY0u8nuSTnOs8QCioodVvL2/v6BwZTpYgfjl3oaGUW6akQxwJLpwu/zR3uI1dBW+03J9tptnrc9IQ3g54KK90=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:f4512859-9bb1-40f9-b75d-2e88a753f290,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:1,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-24
X-CID-META: VersionHash:d36851b,CLOUDID:41df9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 47904bccfc5c11f1b9cf3d4034dccee2-20261220
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 838424497; Sun, 20 Dec 2026 18:01:09 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:08 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:06 +0800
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
Subject: [PATCH 21/34] firmware: mediatek: synchronize VCP IPC callback unregister
Date: Sun, 20 Dec 2026 18:00:15 +0800
Message-ID: <20261220100028.2627682-22-kyrie.wu@mediatek.com>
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

Serialize VCP receive-buffer and callback access with callback registration
and unregister. Keep the callback lock held through receive copying,
callback execution and waiter notification so unregister cannot return
while a callback still uses its private data.

Initialize every channel lock before publishing the device to the mailbox
receive path. Use release/acquire publication and ignore receives before
registration. Wake waiters only after callback and receive-buffer pointers
have been cleared.

Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 drivers/firmware/mtk-vcp-ipc.c | 55 +++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/drivers/firmware/mtk-vcp-ipc.c b/drivers/firmware/mtk-vcp-ipc.c
index 8c9991018895..b38b1bbd19a4 100644
--- a/drivers/firmware/mtk-vcp-ipc.c
+++ b/drivers/firmware/mtk-vcp-ipc.c
@@ -21,6 +21,7 @@
  * struct mtk_ipi_chan_table - channel table that belong to mtk_ipi_device
  * @mbox: the mbox channel number
  * @mbox_pin_cb: callback function
+ * @callback_lock: protects the receive buffer and callback lifetime
  * @holder: keep 1 if there are ipi waiters (to wait the reply)
  * @ipi_record: timestamp of each ipi transmission stage
  * @pin_buf: buffer point
@@ -36,6 +37,8 @@
 struct mtk_ipi_chan_table {
 	u32 mbox;
 	mbox_pin_cb_t mbox_pin_cb;
+	/* Serializes receive copying and callback lifetime. */
+	spinlock_t callback_lock;
 	atomic_t holder;
 	void *pin_buf;
 	void *prdata;
@@ -89,11 +92,16 @@ static void mtk_vcp_ipc_recv(struct mbox_client *c, void *msg)
 	struct mtk_mbox_info *minfo = container_of(c, struct mtk_mbox_info, cl);
 	struct mtk_vcp_ipc *vcp_ipc = minfo->vcp_ipc;
 	struct mtk_ipi_info *ipi_info = msg;
-	struct mtk_ipi_device *ipidev = vcp_ipc->ipi_priv;
+	/* Pairs with publication after all channel locks are initialized. */
+	struct mtk_ipi_device *ipidev = smp_load_acquire(&vcp_ipc->ipi_priv);
 	struct mtk_ipi_chan_table *table;
 	struct mtk_mbox_recv_table *mbox_recv;
+	unsigned long flags;
 	u32 id;
 
+	if (!ipidev)
+		return;
+
 	/* execute all receive pin handler */
 	for (id = 0; id < vcp_ipc->mbdev->recv_count; id++) {
 		mbox_recv = &vcp_ipc->mbdev->recv_table[id];
@@ -104,7 +112,9 @@ static void mtk_vcp_ipc_recv(struct mbox_client *c, void *msg)
 			continue;
 
 		table = &ipidev->table[mbox_recv->ipi_id];
+		spin_lock_irqsave(&table->callback_lock, flags);
 		if (!table->pin_buf) {
+			spin_unlock_irqrestore(&table->callback_lock, flags);
 			dev_err(vcp_ipc->dev, "IPI%d buf is null.\n",
 				mbox_recv->ipi_id);
 			continue;
@@ -124,6 +134,7 @@ static void mtk_vcp_ipc_recv(struct mbox_client *c, void *msg)
 		if (table->recv_opt == MBOX_RECV_MESSAGE ||
 		    atomic_read(&table->holder))
 			complete(&table->notify);
+		spin_unlock_irqrestore(&table->callback_lock, flags);
 	}
 }
 
@@ -258,32 +269,46 @@ EXPORT_SYMBOL(mtk_vcp_ipc_send_compl);
 int mtk_vcp_mbox_ipc_register(struct mtk_ipi_device *ipidev, int id,
 			      mbox_pin_cb_t cb, void *prdata, void *msg)
 {
+	struct mtk_ipi_chan_table *table;
+	unsigned long flags;
+	int ret = IPI_ACTION_DONE;
+
 	if (!ipidev || !ipidev->ipi_inited)
 		return IPI_DEV_ILLEGAL;
 	if (!msg)
 		return IPI_NO_MSGBUF;
 
-	if (ipidev->table[id].pin_buf)
-		return IPI_ALREADY_USED;
-	ipidev->table[id].mbox_pin_cb = cb;
-	ipidev->table[id].pin_buf = msg;
-	ipidev->table[id].prdata = prdata;
+	table = &ipidev->table[id];
+	spin_lock_irqsave(&table->callback_lock, flags);
+	if (table->pin_buf) {
+		ret = IPI_ALREADY_USED;
+	} else {
+		table->mbox_pin_cb = cb;
+		table->pin_buf = msg;
+		table->prdata = prdata;
+	}
+	spin_unlock_irqrestore(&table->callback_lock, flags);
 
-	return IPI_ACTION_DONE;
+	return ret;
 }
 EXPORT_SYMBOL(mtk_vcp_mbox_ipc_register);
 
 int mtk_vcp_mbox_ipc_unregister(struct mtk_ipi_device *ipidev, int id)
 {
+	struct mtk_ipi_chan_table *table;
+	unsigned long flags;
+
 	if (!ipidev || !ipidev->ipi_inited)
 		return IPI_DEV_ILLEGAL;
 
-	/* Drop the ipi and reset the record */
-	complete(&ipidev->table[id].notify);
-
-	ipidev->table[id].mbox_pin_cb = NULL;
-	ipidev->table[id].pin_buf = NULL;
-	ipidev->table[id].prdata = NULL;
+	table = &ipidev->table[id];
+	spin_lock_irqsave(&table->callback_lock, flags);
+	table->mbox_pin_cb = NULL;
+	table->pin_buf = NULL;
+	table->prdata = NULL;
+	/* Wake waiters only after the receive callback has stopped. */
+	complete(&table->notify);
+	spin_unlock_irqrestore(&table->callback_lock, flags);
 
 	return IPI_ACTION_DONE;
 }
@@ -325,11 +350,11 @@ int mtk_vcp_ipc_device_register(struct mtk_ipi_device *ipidev,
 		return -ENOMEM;
 
 	mbdev = vcp_ipc->mbdev;
-	vcp_ipc->ipi_priv = (void *)ipidev;
 	ipidev->table = ipi_chan_table;
 	ipidev->vcp_ipc = vcp_ipc;
 
 	for (index = 0; index < ipi_chan_count; index++) {
+		spin_lock_init(&ipi_chan_table[index].callback_lock);
 		atomic_set(&ipi_chan_table[index].holder, 0);
 		mutex_init(&ipi_chan_table[index].mutex_send);
 		init_completion(&ipi_chan_table[index].notify);
@@ -337,6 +362,8 @@ int mtk_vcp_ipc_device_register(struct mtk_ipi_device *ipidev,
 	}
 
 	ipidev->ipi_inited = 1;
+	/* Publish initialized channel locks to mailbox receive callbacks. */
+	smp_store_release(&vcp_ipc->ipi_priv, ipidev);
 
 	dev_dbg(vcp_ipc->dev, "%s (with %d IPI) has registered.\n",
 		ipidev->name, ipi_chan_count);
