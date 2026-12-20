Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760896;
	b=2rCXMz8BOrSTeloYT6dFPVF2kn1evTGFSTQzJTbnVrVBOyX210/lnVuq2K2tjHZ7KJ6M
	 F8Vm9+CoSaFDzNux0eqCz/cFEUa+jj35SkpEBxNIuNPxcAZMX98XORbgBg+MPWIPFtAPW
	 klNzGB4t2TqJFpgzX8QNSsLEUDvvqloglm0U38qAGAd4GbUndEU3okt1Dw2IR71Jkgrft
	 /0Oy/JxP74hh4nEv6t8lgZamKC//3uwOsYMQgK3i9D3g8DgFB6srZ97W7GaYorc1ZJzol
	 Cai2nZeroNozoNp7ilgP29dZSGe036tI0QowJ76CpCNVuhII8xC+fangOGs/AcmnNlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760896;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=xW1OWKypJRTIHYLjW6EWulGDVfpJi32YNuTHpB+v4ac=;
	b=f4fC6b5v/f8wJ8+6Z+0shjRP89G1WYSCDiLHFCSNj9vteeN8wvpUOuWej1GvqMnQWwiU
	 vV8NyXvlMfhJvLxfH2nZFgD4cgORTbBI39CxeS2/awOiK8eXNsL0wsPhsH8wAshzslrxs
	 jDUET8wej8Mso/redjCxJOiJgYou3ysFFWN40OsfyRd7nWYhP7HLGg+zMD3Ub1cjMgnQH
	 OmHT2VXckuwQm/G8FYLDS8xVio4YhEn1rQynQGPHoJy0INvf+QzBV/XWR+n0+h3qc/4jw
	 YFGMG9gm/PKnsHQD3HJsrjBX3AM3jgINtdMQrTxXA6a5lnxrs1lxGevvLtS6Ncg9k7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IZofaWTc;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4AE606B46D;
	Sun, 20 Dec 2026 10:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4AE606B46D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IZofaWTc
X-UUID: 555988fefc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=xW1OWKypJRTIHYLjW6EWulGDVfpJi32YNuTHpB+v4ac=;
	b=IZofaWTcUCLh67dJDD5tvYMZRpXvIoMLK1wOIOCbHQ3/cZwJ0t15zlykvEMtAZKJU7WknIonkyiqlG4T8SSf485UmuBhQ0s5J77MO9GMuoAYkBz4vSaGKgkDWtIF76lUMJmuMverSnhEh/CEvpGiktnXo+9KInrVIMRjoGbBp+Y=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8c66ace7-6a3c-4bab-9047-043ee9321159,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6cf1aa54-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 555988fefc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1710206232; Sun, 20 Dec 2026 18:01:32 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:31 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:29 +0800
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
Subject: [PATCH 34/34] media: mediatek: vcodec: pin decoder state across media requests
Date: Sun, 20 Dec 2026 18:00:28 +0800
Message-ID: <20261220100028.2627682-35-kyrie.wu@mediatek.com>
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

Retain a V4L2 device reference in each decoder media request and release it
only when the request is freed. Reject allocation and validation after
decoder shutdown while preserving the existing manual request completion
refcount and queue serialization.

Keep a separate V4L2 reference for the registered media devnode until its
final release, so an open media file keeps the embedded media state and
locks alive after unregister. Preserve the media core's devnode driver data
and derive the decoder from it in the release callback.

Retain the video device containing the mem2mem source entity until
media-controller teardown finishes. Otherwise unregistering a video node
without open files can free the source entity before media cleanup.

Serialize video and media registration, entity references and release
callback publication with shutdown. Module ownership remains managed by
media core independently of these device-memory references.
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/decoder/mtk_vcodec_dec_drv.c       | 39 ++++++++++++++-----
 .../vcodec/decoder/mtk_vcodec_dec_drv.h       |  4 ++
 .../vcodec/decoder/mtk_vcodec_dec_stateless.c | 21 +++++++++-
 3 files changed, 52 insertions(+), 12 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
index 2d8752b7e81d..056ef9377687 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
@@ -351,6 +351,15 @@ static void mtk_vcodec_dec_get_chip_model(struct mtk_vcodec_dec_dev *vdec_dev)
 	vdec_dev->chip_model = vdec_dev->vdec_pdata->chip_model;
 }
 
+static void mtk_vcodec_dec_media_release(struct media_devnode *node)
+{
+	struct media_device *mdev = dev_get_drvdata(&node->dev);
+	struct mtk_vcodec_dec_dev *dev =
+		container_of(mdev, struct mtk_vcodec_dec_dev, mdev_dec);
+
+	v4l2_device_put(&dev->v4l2_dev);
+}
+
 static void mtk_vcodec_dec_video_release(struct video_device *vfd)
 {
 	struct mtk_vcodec_dec_dev *dev = video_get_drvdata(vfd);
@@ -451,6 +460,8 @@ static void mtk_vcodec_dec_unregister(struct mtk_vcodec_dec_dev *dev)
 	if (dev->media_controller_registered) {
 		v4l2_m2m_unregister_media_controller(dev->m2m_dev_dec);
 		dev->media_controller_registered = false;
+		put_device(&dev->media_vfd->dev);
+		dev->media_vfd = NULL;
 	}
 	if (dev->dbgfs_initialized) {
 		mtk_vcodec_dbgfs_deinit(&dev->dbgfs);
@@ -583,32 +594,40 @@ static int mtk_vcodec_probe(struct platform_device *pdev)
 		v4l2_disable_ioctl(vfd_dec, VIDIOC_TRY_DECODER_CMD);
 	}
 
+	mutex_lock(&dev->dev_mutex);
+	if (dev->removed) {
+		ret = -ENODEV;
+		goto err_unlock;
+	}
 	ret = video_register_device(vfd_dec, VFL_TYPE_VIDEO, -1);
 	if (ret)
-		goto err_unregister;
+		goto err_unlock;
 	dev->video_registered = true;
 	if (dev->media_initialized) {
 		ret = v4l2_m2m_register_media_controller(dev->m2m_dev_dec, vfd_dec,
 							 MEDIA_ENT_F_PROC_VIDEO_DECODER);
 		if (ret)
-			goto err_unregister;
+			goto err_unlock;
+		/* The mem2mem source entity is embedded in the video device. */
+		get_device(&vfd_dec->dev);
+		dev->media_vfd = vfd_dec;
 		dev->media_controller_registered = true;
+		v4l2_device_get(&dev->v4l2_dev);
 		ret = media_device_register(&dev->mdev_dec);
-		if (ret)
-			goto err_unregister;
+		if (ret) {
+			v4l2_device_put(&dev->v4l2_dev);
+			goto err_unlock;
+		}
+		dev->mdev_dec.devnode->release = mtk_vcodec_dec_media_release;
 	}
 	mtk_vcodec_dbgfs_init(dev, false);
 	dev->dbgfs_initialized = true;
-	mutex_lock(&dev->dev_mutex);
-	if (dev->removed) {
-		mutex_unlock(&dev->dev_mutex);
-		ret = -ENODEV;
-		goto err_unregister;
-	}
 	WRITE_ONCE(dev->ready, true);
 	mutex_unlock(&dev->dev_mutex);
 	return 0;
 
+err_unlock:
+	mutex_unlock(&dev->dev_mutex);
 err_unregister:
 	mtk_vcodec_dec_unregister(dev);
 	return ret;
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
index 1dd498efda85..2e6bdee8a724 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
@@ -149,10 +149,12 @@ struct mtk_vcodec_dec_pdata {
  * struct mtk_vcodec_dec_request - Media request private data.
  * @refcount: Used to ensure we don't complete the request too soon
  * @req: Media Request structure
+ * @dev: Decoder state retained until the media request is freed
  */
 struct mtk_vcodec_dec_request {
 	struct kref refcount;
 	struct media_request req;
+	struct mtk_vcodec_dec_dev *dev;
 };
 
 /**
@@ -255,6 +257,7 @@ struct mtk_vcodec_dec_ctx {
  * @v4l2_dev: V4L2 device to register video devices for.
  * @vfd_dec: Video device for decoder
  * @mdev_dec: Media device for decoder
+ * @media_vfd: Video reference keeping the mem2mem source entity alive
  *
  * @m2m_dev_dec: m2m device for decoder
  * @plat_dev: platform device
@@ -304,6 +307,7 @@ struct mtk_vcodec_dec_dev {
 	struct v4l2_device v4l2_dev;
 	struct video_device *vfd_dec;
 	struct media_device mdev_dec;
+	struct video_device *media_vfd;
 
 	struct v4l2_m2m_dev *m2m_dev_dec;
 	struct platform_device *plat_dev;
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
index da205fc8d338..5533dfff70c1 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
@@ -698,24 +698,41 @@ static int mtk_vcodec_dec_ctrls_setup(struct mtk_vcodec_dec_ctx *ctx)
 
 static struct media_request *fops_media_request_alloc(struct media_device *mdev)
 {
+	struct mtk_vcodec_dec_dev *dev =
+		container_of(mdev, struct mtk_vcodec_dec_dev, mdev_dec);
 	struct mtk_vcodec_dec_request *req;
 
+	mutex_lock(&dev->dev_mutex);
+	if (!dev->ready || dev->removed) {
+		mutex_unlock(&dev->dev_mutex);
+		return NULL;
+	}
 	req = kzalloc_obj(*req);
-
-	return &req->req;
+	if (req) {
+		req->dev = dev;
+		v4l2_device_get(&dev->v4l2_dev);
+	}
+	mutex_unlock(&dev->dev_mutex);
+	return req ? &req->req : NULL;
 }
 
 static void fops_media_request_free(struct media_request *mreq)
 {
 	struct mtk_vcodec_dec_request *req = req_to_dec_req(mreq);
+	struct mtk_vcodec_dec_dev *dev = req->dev;
 
 	kfree(req);
+	v4l2_device_put(&dev->v4l2_dev);
 }
 
 static int fops_media_request_validate(struct media_request *mreq)
 {
+	struct mtk_vcodec_dec_dev *dev = req_to_dec_req(mreq)->dev;
 	const unsigned int buffer_cnt = vb2_request_buffer_cnt(mreq);
 
+	if (!READ_ONCE(dev->ready) || READ_ONCE(dev->removed))
+		return -ENODEV;
+
 	switch (buffer_cnt) {
 	case 1:
 		/* We expect exactly one buffer with the request */
