Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760883;
	b=GSmf/42c1JpVZ5taAW3XVe2OZv+NWozWMNVKkvp8HQ8ZfyfXIFE8BodfQkmX6X8CJkSG
	 8RVoysNM6E0EV9U28knVXwctCwbTebFVLs5r5cj2BXPXh2qkHg/xsTI4wpcP1NYkiCkae
	 vqEAjhyrPa5q0fTtCdopQ9dnPkoLx98v856gAFPpF3+dZsyr0D7hfJ7u1UqyLYTcuv3KZ
	 CnMwN5EFpR1Zlc9nPUnpgLrMvblog9gZxZRSBGyDKk7dj5JqRfv/YA6MoJJcU0ecltpZM
	 tY86Ck1+y9IulF3fy3QcK06jrz5mgsC6Z8gRZjrPC3d/PvqSI30QkwS8CFDkGyY8tdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760883;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=nW6k3L9F3dbnQJnvqWZf5M0+kSruS9nLpMex3O+Umco=;
	b=zhzj7n3Y9K/Lt3bA9D6veUjjNYpxXYciH+erzKjAhnxIWPDYg25H1SV1lO/l3wsE6nJY
	 V9BC00tqrDZAmSYvKRunqNONDT1fGX3pTcGtW/bZZmh+VdSCmYan3jbW2vcPzV1N57wVn
	 OOrL6tueS9/thTrbwLoU8C8UzUKbxmvgq+pdSQl5nQt0e0UOleOkY34YDjb1Hr/fQ2zVV
	 EZ8pOtL9X0qo8JimJCvpAeZa6JmBBphjpJQWpkT5dfLcq5YIQ24SiFwOi2OTsQAsyjtFy
	 7ThEPF/wAa2ZeTs0GRmdq6a2bxAyDDMLi2Bg5ZoALzK5kE6pjmVuG922E8DhIFJ/bRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=oiYktYbg;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DC3606A698;
	Sun, 20 Dec 2026 10:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DC3606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=oiYktYbg
X-UUID: 4d184996fc5c11f1b9cf3d4034dccee2-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=nW6k3L9F3dbnQJnvqWZf5M0+kSruS9nLpMex3O+Umco=;
	b=oiYktYbgz4l8e+gZUTQSAz7a4qnqo/XNjzipFgCoeZcadc+nKW34tafB7IG3OZauVmiPE+wX7HRA3qZLL1Kw9Enq/SODNQqwuoSOfHJ0KezeExA+Ok4Uqax/rTAYyR3q60oXLteCiq3TIppAyZyKVGAGzN0uWyb00TgKeMAqic0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:a9828135-f594-41ff-97c6-e7f495a2d67e,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:9ddf9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4d184996fc5c11f1b9cf3d4034dccee2-20261220
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 422324665; Sun, 20 Dec 2026 18:01:18 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:17 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:15 +0800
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
Subject: [PATCH 26/34] media: mediatek: vcodec: finalize VCP receive state safely
Date: Sun, 20 Dec 2026 18:00:20 +0800
Message-ID: <20261220100028.2627682-27-kyrie.wu@mediatek.com>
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

Keep the VCP provider, receive task, mailbox callback and notifier alive
across decoder runtime close. Unregister codec handlers and release the
runtime feature, then register the feature again on reopen without
recreating synchronization objects or the task.

At final teardown, unregister mailbox and notifier callbacks, join the
receive task, recycle queued message nodes, clear descriptors and release
the provider. Preserve the existing initialization-failure unwind.
Initialize descriptor locks and wait queues before mailbox registration.

Validate the received header and payload length and copy only the declared
payload into a cleared message node, preserving shorter valid mailbox
messages without retaining stale bytes.

Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/common/mtk_vcodec_fw_vcp.c         | 123 +++++++++++-------
 1 file changed, 79 insertions(+), 44 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c
index 2e1de4cc56d4..0e46277a3681 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c
@@ -82,7 +82,7 @@ static int mtk_vcodec_vcp_ipi_register(struct mtk_vcp *vcp, u32 ipi_id, vcp_ipi_
 	if (!vcp)
 		return -EPROBE_DEFER;
 
-	if (WARN_ON(!mtk_vcodec_vcp_ipi_id_valid(ipi_id)) || WARN_ON(!handler))
+	if (WARN_ON(!mtk_vcodec_vcp_ipi_id_valid(ipi_id)))
 		return -EINVAL;
 
 	mtk_vcodec_vcp_ipi_lock(vcp, ipi_id);
@@ -170,6 +170,11 @@ static int mtk_vcodec_vcp_msg_ack_isr(unsigned int id, void *prdata, void *data,
 	struct mtk_vcp_share_obj *obj = data;
 	unsigned long flags;
 
+	if (!data || len < VCP_IPI_HEADER_SIZE ||
+	    obj->len < sizeof(*msg) || obj->len > VCP_SHARE_BUF_SIZE ||
+	    obj->len > len - VCP_IPI_HEADER_SIZE)
+		return -EINVAL;
+
 	msg = (struct vdec_vpu_ipi_ack *)obj->share_buf;
 
 	if (!mtk_vcodec_vcp_ipi_id_valid(obj->id)) {
@@ -181,7 +186,10 @@ static int mtk_vcodec_vcp_msg_ack_isr(unsigned int id, void *prdata, void *data,
 	if (!list_empty(&msg_queue->node_list)) {
 		msg_node = list_entry(msg_queue->node_list.next, struct mtk_vcp_msg_node, list);
 
-		memcpy(&msg_node->ipi_data, obj, sizeof(*obj));
+		memset(&msg_node->ipi_data, 0, sizeof(msg_node->ipi_data));
+		msg_node->ipi_data.id = obj->id;
+		msg_node->ipi_data.len = obj->len;
+		memcpy(msg_node->ipi_data.share_buf, obj->share_buf, obj->len);
 		list_move_tail(&msg_node->list, &msg_queue->msg_list);
 		atomic_inc(&msg_queue->cnt);
 		mtk_vcodec_vcp_msq_queue_unlock(fw, &flags);
@@ -356,10 +364,18 @@ static int mtk_vcodec_vcp_load_firmware(struct mtk_vcodec_fw *fw)
 {
 	struct mtk_vcp_device *vcp_device;
 	int ret, feature_id, mem_id, mailbox_id;
-	int i;
 
 	if (fw->vcp->is_init_done) {
-		dev_dbg(&fw->pdev->dev, "vcp has already been initialized done.\n");
+		vcp_device = fw->vcp->vcp_device;
+		if (!vcp_device)
+			return -ENODEV;
+		if (!fw->vcp->is_register_done) {
+			ret = vcp_device->ops->register_feature(vcp_device,
+							       fw->vcp->feature_id);
+			if (ret < 0)
+				return ret;
+			fw->vcp->is_register_done = true;
+		}
 		return 0;
 	}
 
@@ -408,14 +424,7 @@ static int mtk_vcodec_vcp_load_firmware(struct mtk_vcodec_fw *fw)
 		fw->vcp->is_register_done = true;
 	}
 
-	fw->vcp->is_init_done = true;
-
-	for (i = 0; i < VCP_IPI_MAX; i++)
-		mutex_init(&fw->vcp->ipi_desc[i].lock);
-	mutex_init(&fw->vcp->ipi_mutex);
-
 	if (fw->fw_use == ENCODER) {
-		init_waitqueue_head(&fw->vcp->msg_wq[VCP_IPI_ENCODER]);
 		fw->vcp->msg_thread =
 			kthread_run(mtk_vcodec_vcp_msg_process_thread, fw, "vcp_enc_msq_thread");
 		if (IS_ERR(fw->vcp->msg_thread)) {
@@ -431,11 +440,10 @@ static int mtk_vcodec_vcp_load_firmware(struct mtk_vcodec_fw *fw)
 		dev_dbg(&fw->pdev->dev, "enc vcp init done => va: %p size:0x%x iova:%pad.\n",
 			fw->vcp->vsi_addr, fw->vcp->vsi_size, &fw->vcp->iova_addr);
 
+		fw->vcp->is_init_done = true;
 		return 0;
 	}
 
-	init_waitqueue_head(&fw->vcp->msg_wq[VCP_IPI_LAT_DECODER]);
-	init_waitqueue_head(&fw->vcp->msg_wq[VCP_IPI_CORE_DECODER]);
 	fw->vcp->msg_thread =
 		kthread_run(mtk_vcodec_vcp_msg_process_thread, fw, "vcp_vdec_msq_thread");
 	if (IS_ERR(fw->vcp->msg_thread)) {
@@ -452,6 +460,7 @@ static int mtk_vcodec_vcp_load_firmware(struct mtk_vcodec_fw *fw)
 	dev_dbg(&fw->pdev->dev, "vdec vcp init done => va: %p size:0x%x iova:%pad.\n",
 		fw->vcp->vsi_addr, fw->vcp->vsi_size, &fw->vcp->iova_addr);
 
+	fw->vcp->is_init_done = true;
 	return 0;
 
 err_deregister_feature:
@@ -524,47 +533,66 @@ static int mtk_vcodec_vcp_ipi_send(struct mtk_vcodec_fw *fw, int id, void *buf,
 	return mtk_vcodec_vcp_msg_ipi_send(fw, id, buf, len, wait);
 }
 
-static void mtk_vcodec_vcp_release(struct mtk_vcodec_fw *fw)
+static void mtk_vcodec_vcp_unregister_ipis(struct mtk_vcodec_fw *fw)
 {
-	struct mtk_vcp_device *vcp_device = fw->vcp->vcp_device;
-	struct device *dev = &fw->pdev->dev;
-	int ret;
+	unsigned long id;
 
-	if (!fw->vcp->vcp_device) {
-		dev_err(dev, "vcp device is null\n");
-		return;
-	}
-
-	if (fw->vcp->is_ipi_registered) {
-		mtk_vcp_mbox_ipc_unregister(vcp_get_ipidev(vcp_device), fw->vcp->mailbox_id);
-		fw->vcp->is_ipi_registered = false;
-	}
-
-	if (fw->vcp->msg_thread) {
-		kthread_stop(fw->vcp->msg_thread);
-		fw->vcp->msg_thread = NULL;
+	for_each_set_bit(id, fw->registered_ipis, MTK_VCODEC_MAX_IPIS) {
+		mtk_vcodec_vcp_ipi_register(fw->vcp, id, NULL, NULL);
+		clear_bit(id, fw->registered_ipis);
 	}
+}
 
-	if (fw->vcp->is_notify_registered) {
-		vcp_device->ops->unregister_notify(vcp_device, fw->vcp->feature_id,
-						       &fw->vcp->vcp_notify);
-		fw->vcp->is_notify_registered = false;
-	}
+static void mtk_vcodec_vcp_runtime_release(struct mtk_vcodec_fw *fw)
+{
+	struct mtk_vcp_device *device = fw->vcp->vcp_device;
+	int ret;
 
-	if (!fw->vcp->is_register_done) {
-		fw->vcp->is_init_done = false;
-		goto put_device;
-	}
+	mtk_vcodec_vcp_unregister_ipis(fw);
+	if (!device || !fw->vcp->is_register_done)
+		return;
 
-	ret = vcp_device->ops->deregister_feature(vcp_device, fw->vcp->feature_id);
+	ret = device->ops->deregister_feature(device, fw->vcp->feature_id);
 	if (ret < 0)
-		dev_err(dev, "deregister feature_id(%d) fail(%d)\n", fw->vcp->feature_id, ret);
+		dev_err(&fw->pdev->dev, "deregister feature %d failed: %d\n",
+			fw->vcp->feature_id, ret);
 	else
 		fw->vcp->is_register_done = false;
+}
 
-	fw->vcp->is_init_done = false;
+static void mtk_vcodec_vcp_deinit(struct mtk_vcodec_fw *fw)
+{
+	struct mtk_vcp *vcp = fw->vcp;
+	struct mtk_vcp_device *device = vcp->vcp_device;
+	unsigned long flags;
+
+	if (!device)
+		return;
 
-put_device:
+	if (vcp->is_ipi_registered) {
+		mtk_vcp_mbox_ipc_unregister(vcp_get_ipidev(device), vcp->mailbox_id);
+		vcp->is_ipi_registered = false;
+	}
+	if (vcp->is_notify_registered) {
+		device->ops->unregister_notify(device, vcp->feature_id, &vcp->vcp_notify);
+		vcp->is_notify_registered = false;
+	}
+	if (vcp->msg_thread) {
+		kthread_stop(vcp->msg_thread);
+		vcp->msg_thread = NULL;
+	}
+
+	spin_lock_irqsave(&vcp->msg_queue.lock, flags);
+	list_splice_tail_init(&vcp->msg_queue.msg_list, &vcp->msg_queue.node_list);
+	atomic_set(&vcp->msg_queue.cnt, 0);
+	spin_unlock_irqrestore(&vcp->msg_queue.lock, flags);
+
+	mtk_vcodec_vcp_runtime_release(fw);
+	vcp->is_init_done = false;
+	vcp->vsi_addr = NULL;
+	vcp->vsi_core_addr = NULL;
+	vcp->iova_addr = 0;
+	vcp->vsi_size = 0;
 	mtk_vcodec_vcp_put_device(fw);
 }
 
@@ -580,7 +608,9 @@ static const struct mtk_vcodec_fw_ops mtk_vcodec_vcp_msg = {
 	.map_dm_addr = mtk_vcodec_vcp_dm_addr,
 	.ipi_register = mtk_vcodec_vcp_set_ipi_register,
 	.ipi_send = mtk_vcodec_vcp_ipi_send,
-	.release = mtk_vcodec_vcp_release,
+	.release = mtk_vcodec_vcp_deinit,
+	.runtime_release = mtk_vcodec_vcp_runtime_release,
+	.deinit = mtk_vcodec_vcp_deinit,
 	.get_fw_dev = mtk_vcodec_vcp_get_fw_dev,
 };
 
@@ -621,6 +651,11 @@ struct mtk_vcodec_fw *mtk_vcodec_fw_vcp_init(void *priv, enum mtk_vcodec_fw_use
 	spin_lock_init(&fw->vcp->msg_queue.lock);
 	init_waitqueue_head(&fw->vcp->msg_queue.wq);
 	atomic_set(&fw->vcp->msg_queue.cnt, 0);
+	mutex_init(&fw->vcp->ipi_mutex);
+	for (i = 0; i < VCP_IPI_MAX; i++) {
+		mutex_init(&fw->vcp->ipi_desc[i].lock);
+		init_waitqueue_head(&fw->vcp->msg_wq[i]);
+	}
 	fw->vcp->pdev = plat_dev;
 
 	for (i = 0; i < VCP_MAX_MQ_NODE_CNT; i++) {
