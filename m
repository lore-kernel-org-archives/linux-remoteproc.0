Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760895;
	b=Ypy1mMjxBDTNf4MauPzUd06dDnUUde2xFFZoYN0ohnoScAPQMbvjqJacPVCLh5QdoYm9
	 KmBDLw9wCI1EF5GOzkWgY0KWNHhV+IeB97VpH86eeXOgblOPoR+P119kugxZ9TSP23eX9
	 X5jMvGa/CcN/sBogydIVDRoyTmydetnQ505bP/652vwdCcnSiEpSluBMGYTj7LZn4Dr2N
	 araWvRX3pIWAZhePQs/khHLOaFl7y0HhgQnzY6bT3FNux/PI4c/uW02m580tg1Hg+z/AN
	 P+9xZ/I4pcgzSug53sM6cVQhQHYutTJ8EseJHSOr7PW1/1L5siSN4Iipf3f7sy/UTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760895;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=WWKf/yY6NT/3I1AMqRU6gIBhElBeBUR/1SNpAx2dk/Y=;
	b=xrjgvl3t8eBq/6VDTVApkzm6AUH9y/tXWkiX5Xd3yobmB/IHeJPfBk9Q7lVd57cb+4+1
	 J5zYfpZGXqeSAG8Mv7tbeUq9+Bx1X71TMGEQAgaE0oOpmFYHtIfpDOrYIUb1uHcuTKSIk
	 1WDmE3kXV8VHbCBFHpRIQim+5FUEoKTrTz3gPvcsv8ze3eeYcsYKWTQX2nvmeS7MKVrJS
	 jydAzFR7V6XgcsLWpHrphnT8gqlTtz5WXmWg5hPNs30PnA7vQSE8p3BmV1uWtZ7i1372k
	 2YyqOMh3+d+9LaM6HFWEvQNKgRl2A29q5Hrris9vAsedh/I1Eydz1k2cncJWz7zLftA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=om9+MhEk;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996A7606A6A7;
	Sun, 20 Dec 2026 10:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 996A7606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=om9+MhEk
X-UUID: 531f280afc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=WWKf/yY6NT/3I1AMqRU6gIBhElBeBUR/1SNpAx2dk/Y=;
	b=om9+MhEkbJklwCbSswH8ts2+1PaiLrIylnM/uSnkISuqdYa3ET6iPjtyi4xp+tQfPhq+ddfJL3pcvpjvqxb6c44LoO+K3QchIa3vmqQVmLWAcXO+Gv5Tfd+w8lPGq5qaAWSISBiuUOylm/4BHQYABMhq0jX8lGWFG0+W/c1ADBY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:4f59476c-2297-49b5-8c3a-cba90d3a7239,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:eb172b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 531f280afc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1227296284; Sun, 20 Dec 2026 18:01:28 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:27 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:26 +0800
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
Subject: [PATCH 32/34] media: mediatek: vcodec: retain decoder state through normal device teardown
Date: Sun, 20 Dec 2026 18:00:26 +0800
Message-ID: <20261220100028.2627682-33-kyrie.wu@mediatek.com>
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

Open video files can survive platform removal. Allocate decoder device
state independently of devres and release the mem2mem device, media locks
and workqueues from the final V4L2 device release callback. Hold the parent
device until that callback and clear the video pointer when V4L2 finally
releases it.

Shutdown rejects opens and jobs, unregisters the video node, suspends
scheduling, flushes frontend work and drains transitive CORE work before
streaming teardown and instance deinitialization. Quiesce IRQs and firmware
while resources are still present. Late close retains framework state,
skips runtime firmware release and avoids flushing hardware after removal.

Unify probe failure cleanup, including unpublished video allocations, and
retain the existing manual request completion model. This normal decoder
lifetime foundation is required before request and child-device references
can safely retain it.

Unregister the video node during shutdown while holding the device
mutex. Later cleanup uses the recorded registration state to release only
unpublished video allocations, without looking up a registered node that
a final file close may already have released.

Ordinary close stops this instance's LAT work and releases its mem2mem
context, then flushes its initialized CORE worker before deinitializing
decoder state. Other instances remain able to submit to the shared CORE
workqueue. Draining that shared queue during a single instance's close
rejects LAT submissions from other instances and loses their CORE jobs.

The sapphire backport previously timed out after 300 seconds in the AV1
maximum and dynamic concurrent-instance tests. With per-instance CORE
synchronization they pass in 16.138 and 6.516 seconds; the previously
blocked AVC resource-consumption test also passes. This correction and
explanation were prepared with AI assistance using teardown code review
and CTS device logs.

Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/decoder/mtk_vcodec_dec.c  |  10 +-
 .../vcodec/decoder/mtk_vcodec_dec_drv.c       | 363 +++++++++++-------
 .../vcodec/decoder/mtk_vcodec_dec_drv.h       |  16 +
 3 files changed, 247 insertions(+), 142 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
index d55e3c09e00f..b55886cd8d74 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
@@ -873,6 +873,8 @@ int vb2ops_vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 {
 	struct mtk_vcodec_dec_ctx *ctx = vb2_get_drv_priv(q);
 
+	if (READ_ONCE(ctx->dev->removed))
+		return -ENODEV;
 	if (ctx->state == MTK_STATE_FLUSH)
 		ctx->state = MTK_STATE_HEADER;
 
@@ -904,7 +906,7 @@ void vb2ops_vdec_stop_streaming(struct vb2_queue *q)
 		return;
 	}
 
-	if (ctx->state >= MTK_STATE_HEADER) {
+	if (!READ_ONCE(ctx->dev->removed) && ctx->state >= MTK_STATE_HEADER) {
 
 		/* Until STREAMOFF is called on the CAPTURE queue
 		 * (acknowledging the event), the driver operates
@@ -942,6 +944,10 @@ static void m2mops_vdec_device_run(void *priv)
 	struct mtk_vcodec_dec_ctx *ctx = priv;
 	struct mtk_vcodec_dec_dev *dev = ctx->dev;
 
+	if (READ_ONCE(dev->removed)) {
+		v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
+		return;
+	}
 	queue_work(dev->decode_workqueue, &ctx->decode_work);
 }
 
@@ -951,7 +957,7 @@ static int m2mops_vdec_job_ready(void *m2m_priv)
 
 	mtk_v4l2_vdec_dbg(3, ctx, "[%d]", ctx->id);
 
-	if (ctx->state == MTK_STATE_ABORT)
+	if (READ_ONCE(ctx->dev->removed) || ctx->state == MTK_STATE_ABORT)
 		return 0;
 
 	if ((ctx->last_decoded_picinfo.pic_w != ctx->picinfo.pic_w) ||
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
index c18ea95595b5..68e445f7b62c 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
@@ -60,6 +60,8 @@ static irqreturn_t mtk_vcodec_dec_irq_handler(int irq, void *priv)
 					VDEC_IRQ_CFG_REG;
 
 	ctx = mtk_vcodec_get_curr_ctx(dev, MTK_VDEC_CORE);
+	if (!ctx)
+		return IRQ_HANDLED;
 
 	if (!mtk_vcodec_is_hw_active(dev)) {
 		mtk_v4l2_vdec_err(ctx, "DEC ISR, VDEC active is not 0x0");
@@ -179,6 +181,7 @@ static int mtk_vcodec_init_dec_resources(struct mtk_vcodec_dec_dev *dev)
 	if (ret) {
 		dev_err(&pdev->dev, "failed to install dev->dec_irq %d (%d)",
 			dev->dec_irq, ret);
+		dev->dec_irq = -1;
 		return ret;
 	}
 
@@ -189,6 +192,7 @@ static int mtk_vcodec_init_dec_resources(struct mtk_vcodec_dec_dev *dev)
 	}
 
 	pm_runtime_enable(&pdev->dev);
+	dev->pm_enabled = true;
 	return 0;
 }
 
@@ -205,6 +209,11 @@ static int fops_vcodec_open(struct file *file)
 		return -ENOMEM;
 
 	mutex_lock(&dev->dev_mutex);
+	if (!dev->ready || dev->removed) {
+		mutex_unlock(&dev->dev_mutex);
+		kfree(ctx);
+		return -ENODEV;
+	}
 	ctx->id = dev->id_counter++;
 	v4l2_fh_init(&ctx->fh, video_devdata(file));
 	v4l2_fh_add(&ctx->fh, file);
@@ -306,7 +315,11 @@ static int fops_vcodec_release(struct file *file)
 	 * Second, the decoder will be flushed and all the buffers will be
 	 * returned in stop_streaming.
 	 */
+	flush_work(&ctx->decode_work);
 	v4l2_m2m_ctx_release(ctx->m2m_ctx);
+	/* Other instances can still submit to the shared CORE workqueue. */
+	if (ctx->msg_queue.wdma_addr.size)
+		flush_work(&ctx->msg_queue.core_work);
 	mtk_vcodec_dec_release(ctx);
 
 	v4l2_fh_del(&ctx->fh, file);
@@ -317,7 +330,7 @@ static int fops_vcodec_release(struct file *file)
 	spin_lock_irqsave(&dev->dev_ctx_lock, flags);
 	list_del_init(&ctx->list);
 	spin_unlock_irqrestore(&dev->dev_ctx_lock, flags);
-	if (list_empty(&dev->ctx_list))
+	if (!dev->removed && list_empty(&dev->ctx_list))
 		mtk_vcodec_fw_runtime_release(dev->fw_handler);
 	kfree(ctx);
 	mutex_unlock(&dev->dev_mutex);
@@ -338,179 +351,271 @@ static void mtk_vcodec_dec_get_chip_model(struct mtk_vcodec_dec_dev *vdec_dev)
 	vdec_dev->chip_model = vdec_dev->vdec_pdata->chip_model;
 }
 
+static void mtk_vcodec_dec_video_release(struct video_device *vfd)
+{
+	struct mtk_vcodec_dec_dev *dev = video_get_drvdata(vfd);
+
+	WRITE_ONCE(dev->vfd_dec, NULL);
+	video_device_release(vfd);
+}
+
+static void mtk_vcodec_dec_dev_release(struct v4l2_device *v4l2_dev)
+{
+	struct mtk_vcodec_dec_dev *dev =
+		container_of(v4l2_dev, struct mtk_vcodec_dec_dev, v4l2_dev);
+
+	if (dev->media_initialized)
+		media_device_cleanup(&dev->mdev_dec);
+	if (dev->m2m_dev_dec)
+		v4l2_m2m_release(dev->m2m_dev_dec);
+	if (dev->decode_workqueue)
+		destroy_workqueue(dev->decode_workqueue);
+	if (dev->core_workqueue)
+		destroy_workqueue(dev->core_workqueue);
+	put_device(&dev->plat_dev->dev);
+	kfree(dev);
+}
+
+static void mtk_vcodec_dec_stop_irq(int irq)
+{
+	struct irq_data *data;
+
+	if (irq < 0)
+		return;
+	data = irq_get_irq_data(irq);
+	if (data && !irqd_irq_disabled(data))
+		disable_irq(irq);
+	synchronize_irq(irq);
+}
+
+void mtk_vcodec_dec_shutdown(struct mtk_vcodec_dec_dev *dev)
+{
+	struct mtk_vcodec_dec_ctx *ctx;
+	struct mtk_vdec_hw_dev *hw;
+	int i;
+
+	if (dev->media_initialized)
+		mutex_lock(&dev->mdev_dec.req_queue_mutex);
+	mutex_lock(&dev->dev_mutex);
+	if (dev->removed)
+		goto unlock;
+
+	WRITE_ONCE(dev->ready, false);
+	WRITE_ONCE(dev->removed, true);
+	if (dev->vfd_dec && video_is_registered(dev->vfd_dec))
+		video_unregister_device(dev->vfd_dec);
+	if (dev->m2m_dev_dec)
+		v4l2_m2m_suspend(dev->m2m_dev_dec);
+	/* LAT may enqueue CORE, and CORE may enqueue another CORE job. */
+	if (dev->decode_workqueue)
+		flush_workqueue(dev->decode_workqueue);
+	if (dev->core_workqueue)
+		drain_workqueue(dev->core_workqueue);
+
+	list_for_each_entry(ctx, &dev->ctx_list, list) {
+		if (vb2_is_streaming(v4l2_m2m_get_src_vq(ctx->m2m_ctx)))
+			v4l2_m2m_streamoff(NULL, ctx->m2m_ctx,
+					   V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
+		if (vb2_is_streaming(v4l2_m2m_get_dst_vq(ctx->m2m_ctx)))
+			v4l2_m2m_streamoff(NULL, ctx->m2m_ctx,
+					   V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		mtk_vcodec_dec_release(ctx);
+		mtk_vcodec_dbgfs_remove(dev, ctx->id);
+		ctx->state = MTK_STATE_ABORT;
+	}
+	if (dev->core_workqueue)
+		drain_workqueue(dev->core_workqueue);
+	if (!dev->vdec_pdata->is_subdev_supported) {
+		mtk_vcodec_dec_stop_irq(dev->dec_irq);
+	} else {
+		for (i = 0; i < MTK_VDEC_HW_MAX; i++) {
+			hw = dev->subdev_dev[i];
+			if (hw && IS_SUPPORT_VDEC_HW_IRQ(i))
+				mtk_vcodec_dec_stop_irq(hw->dec_irq);
+		}
+	}
+	mtk_vcodec_fw_deinit(dev->fw_handler);
+	dev->fw_handler = NULL;
+unlock:
+	mutex_unlock(&dev->dev_mutex);
+	if (dev->media_initialized)
+		mutex_unlock(&dev->mdev_dec.req_queue_mutex);
+}
+EXPORT_SYMBOL_GPL(mtk_vcodec_dec_shutdown);
+
+static void mtk_vcodec_dec_unregister(struct mtk_vcodec_dec_dev *dev)
+{
+	mtk_vcodec_dec_shutdown(dev);
+	if (dev->media_initialized)
+		media_device_unregister(&dev->mdev_dec);
+	if (dev->media_controller_registered) {
+		v4l2_m2m_unregister_media_controller(dev->m2m_dev_dec);
+		dev->media_controller_registered = false;
+	}
+	if (dev->dbgfs_initialized) {
+		mtk_vcodec_dbgfs_deinit(&dev->dbgfs);
+		dev->dbgfs_initialized = false;
+	}
+	/* Registered video devices were already unregistered by shutdown. */
+	if (!dev->video_registered && dev->vfd_dec)
+		mtk_vcodec_dec_video_release(dev->vfd_dec);
+	if (dev->vdec_pdata->is_subdev_supported) {
+		of_platform_depopulate(&dev->plat_dev->dev);
+	} else if (dev->pm_enabled) {
+		pm_runtime_disable(dev->pm.dev);
+		dev->pm_enabled = false;
+	}
+	v4l2_device_unregister(&dev->v4l2_dev);
+	platform_set_drvdata(dev->plat_dev, NULL);
+	v4l2_device_put(&dev->v4l2_dev);
+}
+
 static int mtk_vcodec_probe(struct platform_device *pdev)
 {
 	struct mtk_vcodec_dec_dev *dev;
 	struct video_device *vfd_dec;
 	int i, ret;
 
-	dev = devm_kzalloc_obj(&pdev->dev, *dev);
+	dev = kzalloc_obj(*dev);
 	if (!dev)
 		return -ENOMEM;
 
 	INIT_LIST_HEAD(&dev->ctx_list);
 	dev->plat_dev = pdev;
-
+	get_device(&pdev->dev);
+	dev->dec_irq = -1;
+	for (i = 0; i < MTK_VDEC_HW_MAX; i++)
+		mutex_init(&dev->dec_mutex[i]);
+	mutex_init(&dev->dev_mutex);
+	spin_lock_init(&dev->dev_ctx_lock);
+	spin_lock_init(&dev->irqlock);
+	atomic_set(&dev->dec_active_cnt, 0);
+	mutex_init(&dev->dec_racing_info_mutex);
 	dev->vdec_pdata = of_device_get_match_data(&pdev->dev);
 	mtk_vcodec_dec_get_chip_model(dev);
+
 	dma_set_max_seg_size(&pdev->dev, UINT_MAX);
 	if (dev->chip_model == 8196) {
 		ret = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(36));
-		if (ret) {
-			dev_err(&pdev->dev, "Failed to enable 36-bit DMA: %d\n", ret);
-			return ret;
-		}
+		if (ret)
+			goto err_free;
 	}
 
 	dev->fw_handler = mtk_vcodec_fw_select(dev, DECODER,
 					       dev->vdec_pdata->fw_init);
-	if (IS_ERR(dev->fw_handler))
-		return PTR_ERR(dev->fw_handler);
+	if (IS_ERR(dev->fw_handler)) {
+		ret = PTR_ERR(dev->fw_handler);
+		goto err_free;
+	}
+
+	snprintf(dev->v4l2_dev.name, sizeof(dev->v4l2_dev.name), "%s",
+		 "[/MTK_V4L2_VDEC]");
+	dev->v4l2_dev.release = mtk_vcodec_dec_dev_release;
+	ret = v4l2_device_register(&pdev->dev, &dev->v4l2_dev);
+	if (ret)
+		goto err_fw;
+	platform_set_drvdata(pdev, dev);
 
 	ret = mtk_vcodec_init_dec_resources(dev);
-	if (ret) {
-		dev_err(&pdev->dev, "Failed to init dec resources");
-		goto err_dec_pm;
-	}
+	if (ret)
+		goto err_unregister;
 
 	if (IS_VDEC_LAT_ARCH(dev->vdec_pdata->hw_arch)) {
 		dev->core_workqueue =
 			alloc_ordered_workqueue("core-decoder",
 						WQ_MEM_RECLAIM | WQ_FREEZABLE);
 		if (!dev->core_workqueue) {
-			dev_dbg(&pdev->dev, "Failed to create core workqueue");
-			ret = -EINVAL;
-			goto err_res;
+			ret = -ENOMEM;
+			goto err_unregister;
 		}
 	}
-
-	for (i = 0; i < MTK_VDEC_HW_MAX; i++)
-		mutex_init(&dev->dec_mutex[i]);
-	mutex_init(&dev->dev_mutex);
-	spin_lock_init(&dev->dev_ctx_lock);
-	spin_lock_init(&dev->irqlock);
-
-	snprintf(dev->v4l2_dev.name, sizeof(dev->v4l2_dev.name), "%s",
-		"[/MTK_V4L2_VDEC]");
-
-	ret = v4l2_device_register(&pdev->dev, &dev->v4l2_dev);
-	if (ret) {
-		dev_err(&pdev->dev, "v4l2_device_register err=%d", ret);
-		goto err_core_workq;
-	}
-
-	vfd_dec = video_device_alloc();
-	if (!vfd_dec) {
-		dev_err(&pdev->dev, "Failed to allocate video device");
-		ret = -ENOMEM;
-		goto err_dec_alloc;
-	}
-	vfd_dec->fops		= &mtk_vcodec_fops;
-	vfd_dec->ioctl_ops	= &mtk_vdec_ioctl_ops;
-	vfd_dec->release	= video_device_release;
-	vfd_dec->lock		= &dev->dev_mutex;
-	vfd_dec->v4l2_dev	= &dev->v4l2_dev;
-	vfd_dec->vfl_dir	= VFL_DIR_M2M;
-	vfd_dec->device_caps	= V4L2_CAP_VIDEO_M2M_MPLANE |
-			V4L2_CAP_STREAMING;
-
-	snprintf(vfd_dec->name, sizeof(vfd_dec->name), "%s",
-		MTK_VCODEC_DEC_NAME);
-	video_set_drvdata(vfd_dec, dev);
-	dev->vfd_dec = vfd_dec;
-	platform_set_drvdata(pdev, dev);
-
 	dev->m2m_dev_dec = v4l2_m2m_init(&mtk_vdec_m2m_ops);
-	if (IS_ERR((__force void *)dev->m2m_dev_dec)) {
-		dev_err(&pdev->dev, "Failed to init mem2mem dec device");
-		ret = PTR_ERR((__force void *)dev->m2m_dev_dec);
-		goto err_dec_alloc;
+	if (IS_ERR(dev->m2m_dev_dec)) {
+		ret = PTR_ERR(dev->m2m_dev_dec);
+		dev->m2m_dev_dec = NULL;
+		goto err_unregister;
 	}
 
 	dev->decode_workqueue =
 		alloc_ordered_workqueue(MTK_VCODEC_DEC_NAME,
-			WQ_MEM_RECLAIM | WQ_FREEZABLE);
+					WQ_MEM_RECLAIM | WQ_FREEZABLE);
 	if (!dev->decode_workqueue) {
-		dev_err(&pdev->dev, "Failed to create decode workqueue");
-		ret = -EINVAL;
-		goto err_event_workq;
+		ret = -ENOMEM;
+		goto err_unregister;
 	}
 
+	if (dev->vdec_pdata->uses_stateless_api) {
+		dev->mdev_dec.dev = &pdev->dev;
+		strscpy(dev->mdev_dec.model, MTK_VCODEC_DEC_NAME,
+			sizeof(dev->mdev_dec.model));
+		media_device_init(&dev->mdev_dec);
+		dev->media_initialized = true;
+		dev->mdev_dec.ops = &mtk_vcodec_media_ops;
+		dev->v4l2_dev.mdev = &dev->mdev_dec;
+	}
 	if (dev->vdec_pdata->is_subdev_supported) {
 		ret = of_platform_populate(pdev->dev.of_node, NULL, NULL,
 					   &pdev->dev);
-		if (ret) {
-			dev_err(&pdev->dev, "Main device of_platform_populate failed.");
-			goto err_reg_cont;
-		}
+		if (ret)
+			goto err_unregister;
 	} else {
 		set_bit(MTK_VDEC_CORE, dev->subdev_bitmap);
 	}
 
-	atomic_set(&dev->dec_active_cnt, 0);
-	memset(dev->vdec_racing_info, 0, sizeof(dev->vdec_racing_info));
-	mutex_init(&dev->dec_racing_info_mutex);
-
-	ret = video_register_device(vfd_dec, VFL_TYPE_VIDEO, -1);
-	if (ret) {
-		dev_err(&pdev->dev, "Failed to register video device");
-		goto err_reg_cont;
+	vfd_dec = video_device_alloc();
+	if (!vfd_dec) {
+		ret = -ENOMEM;
+		goto err_unregister;
 	}
-
+	vfd_dec->fops = &mtk_vcodec_fops;
+	vfd_dec->ioctl_ops = &mtk_vdec_ioctl_ops;
+	vfd_dec->release = mtk_vcodec_dec_video_release;
+	vfd_dec->lock = &dev->dev_mutex;
+	vfd_dec->v4l2_dev = &dev->v4l2_dev;
+	vfd_dec->vfl_dir = VFL_DIR_M2M;
+	vfd_dec->device_caps = V4L2_CAP_VIDEO_M2M_MPLANE | V4L2_CAP_STREAMING;
+	snprintf(vfd_dec->name, sizeof(vfd_dec->name), "%s", MTK_VCODEC_DEC_NAME);
+	video_set_drvdata(vfd_dec, dev);
+	dev->vfd_dec = vfd_dec;
 	if (dev->vdec_pdata->uses_stateless_api) {
 		v4l2_disable_ioctl(vfd_dec, VIDIOC_DECODER_CMD);
 		v4l2_disable_ioctl(vfd_dec, VIDIOC_TRY_DECODER_CMD);
+	}
 
-		dev->mdev_dec.dev = &pdev->dev;
-		strscpy(dev->mdev_dec.model, MTK_VCODEC_DEC_NAME,
-			sizeof(dev->mdev_dec.model));
-
-		media_device_init(&dev->mdev_dec);
-		dev->mdev_dec.ops = &mtk_vcodec_media_ops;
-		dev->v4l2_dev.mdev = &dev->mdev_dec;
-
-		ret = v4l2_m2m_register_media_controller(dev->m2m_dev_dec, dev->vfd_dec,
+	ret = video_register_device(vfd_dec, VFL_TYPE_VIDEO, -1);
+	if (ret)
+		goto err_unregister;
+	dev->video_registered = true;
+	if (dev->media_initialized) {
+		ret = v4l2_m2m_register_media_controller(dev->m2m_dev_dec, vfd_dec,
 							 MEDIA_ENT_F_PROC_VIDEO_DECODER);
-		if (ret) {
-			dev_err(&pdev->dev, "Failed to register media controller");
-			goto err_dec_mem_init;
-		}
-
+		if (ret)
+			goto err_unregister;
+		dev->media_controller_registered = true;
 		ret = media_device_register(&dev->mdev_dec);
-		if (ret) {
-			dev_err(&pdev->dev, "Failed to register media device");
-			goto err_media_reg;
-		}
-
-		dev_dbg(&pdev->dev, "media registered as /dev/media%d",
-			dev->mdev_dec.devnode->minor);
+		if (ret)
+			goto err_unregister;
 	}
-
 	mtk_vcodec_dbgfs_init(dev, false);
-	dev_dbg(&pdev->dev, "decoder registered as /dev/video%d", vfd_dec->minor);
-
+	dev->dbgfs_initialized = true;
+	mutex_lock(&dev->dev_mutex);
+	if (dev->removed) {
+		mutex_unlock(&dev->dev_mutex);
+		ret = -ENODEV;
+		goto err_unregister;
+	}
+	WRITE_ONCE(dev->ready, true);
+	mutex_unlock(&dev->dev_mutex);
 	return 0;
 
-err_media_reg:
-	v4l2_m2m_unregister_media_controller(dev->m2m_dev_dec);
-err_dec_mem_init:
-	video_unregister_device(vfd_dec);
-err_reg_cont:
-	if (dev->vdec_pdata->uses_stateless_api)
-		media_device_cleanup(&dev->mdev_dec);
-	destroy_workqueue(dev->decode_workqueue);
-err_event_workq:
-	v4l2_m2m_release(dev->m2m_dev_dec);
-err_dec_alloc:
-	v4l2_device_unregister(&dev->v4l2_dev);
-err_core_workq:
-	if (IS_VDEC_LAT_ARCH(dev->vdec_pdata->hw_arch))
-		destroy_workqueue(dev->core_workqueue);
-err_res:
-	if (!dev->vdec_pdata->is_subdev_supported)
-		pm_runtime_disable(dev->pm.dev);
-err_dec_pm:
+err_unregister:
+	mtk_vcodec_dec_unregister(dev);
+	return ret;
+err_fw:
 	mtk_vcodec_fw_deinit(dev->fw_handler);
+err_free:
+	put_device(&pdev->dev);
+	kfree(dev);
 	return ret;
 }
 
@@ -554,29 +659,7 @@ MODULE_DEVICE_TABLE(of, mtk_vcodec_match);
 
 static void mtk_vcodec_dec_remove(struct platform_device *pdev)
 {
-	struct mtk_vcodec_dec_dev *dev = platform_get_drvdata(pdev);
-
-	destroy_workqueue(dev->decode_workqueue);
-	if (IS_VDEC_LAT_ARCH(dev->vdec_pdata->hw_arch))
-		destroy_workqueue(dev->core_workqueue);
-
-	if (media_devnode_is_registered(dev->mdev_dec.devnode)) {
-		media_device_unregister(&dev->mdev_dec);
-		v4l2_m2m_unregister_media_controller(dev->m2m_dev_dec);
-		media_device_cleanup(&dev->mdev_dec);
-	}
-
-	if (dev->m2m_dev_dec)
-		v4l2_m2m_release(dev->m2m_dev_dec);
-
-	if (dev->vfd_dec)
-		video_unregister_device(dev->vfd_dec);
-
-	mtk_vcodec_dbgfs_deinit(&dev->dbgfs);
-	v4l2_device_unregister(&dev->v4l2_dev);
-	if (!dev->vdec_pdata->is_subdev_supported)
-		pm_runtime_disable(dev->pm.dev);
-	mtk_vcodec_fw_deinit(dev->fw_handler);
+	mtk_vcodec_dec_unregister(platform_get_drvdata(pdev));
 }
 
 static struct platform_driver mtk_vcodec_dec_driver = {
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
index 0bde1c5b5aa0..8a89fa588eb5 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
@@ -290,6 +290,13 @@ struct mtk_vcodec_dec_ctx {
  * @dec_racing_info_mutex: mutex lock used for inner racing mode
  * @dbgfs: debug log related information
  *
+ * @ready: probe completed and new opens are allowed
+ * @removed: shutdown has started; protected by dev_mutex
+ * @media_initialized: media locks require final cleanup
+ * @media_controller_registered: media entities require unregister
+ * @dbgfs_initialized: debugfs entries require removal
+ * @pm_enabled: runtime PM requires disabling
+ * @video_registered: video registration succeeded; release belongs to V4L2
  * @chip_model: used to distinguish platforms and select the correct codec configuration values
  */
 struct mtk_vcodec_dec_dev {
@@ -334,6 +341,13 @@ struct mtk_vcodec_dec_dev {
 	struct mtk_vcodec_dbgfs dbgfs;
 
 	unsigned int chip_model;
+	bool ready;
+	bool removed;
+	bool media_initialized;
+	bool media_controller_registered;
+	bool dbgfs_initialized;
+	bool pm_enabled;
+	bool video_registered;
 };
 
 static inline struct mtk_vcodec_dec_ctx *fh_to_dec_ctx(struct v4l2_fh *fh)
@@ -376,4 +390,6 @@ wake_up_dec_ctx(struct mtk_vcodec_dec_ctx *ctx, unsigned int reason, unsigned in
 #define mtk_v4l2_vdec_dbg(level, ctx, fmt, args...)             \
 	mtk_v4l2_debug((ctx)->dev->plat_dev, level, fmt, ##args)
 
+void mtk_vcodec_dec_shutdown(struct mtk_vcodec_dec_dev *dev);
+
 #endif /* _MTK_VCODEC_DEC_DRV_H_ */
