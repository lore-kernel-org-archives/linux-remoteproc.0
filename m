Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760856;
	b=gtusNvgBEHVPF6RyxQMkPGgJoLapuqGwxsnQMQ7v5WwUYe8vrTsXCEo+OwE/qpO2ZvM+
	 GFddqVnneVffPjII+7DRyFtcCqLsxvaIYlOtFY3F/bWyKtzUmTyZ/XHVPMKYMYNSJaP/w
	 7r3/+Jkqn8GNdljlMx3ALUU7Qc0ZRh4MBdeH6HngBq4yLFwpjZC3j9LpUMExlXoHkDlxm
	 hV5McZdvRgc+Z06ceKO5n2geq57NoIYBPef77zh1vGU1mASH8P5eGp6vLjjbJVf0Gnqp8
	 wHPak5nwndKDyi410Q0slMzCVXlLRzYyWGOg+qQrKZ7fS7uSNn18sE9rbK3RYHjhvUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760856;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=HlrNi6ryxisKPPtzth2ZCCsXUcbMx7d3af9nE2DUP1U=;
	b=zcydg+/8rb2B7reUfALp1NHmUavVlLJprNHDb/nN1PbN8eoFluUCTyQWOdvtPK2JNgpb
	 hxdZub5IiggWSXbCQkEH43N+dLzrPNIrIckS+4tO+mturK/33eBYQaw7j4aJciO5vG7XT
	 jSVbFcwTqx192NLCIt3sN77bREaRaVKhEzRwwGTuGeFM6JslYsk07Mc0cZk+t731v1Yl5
	 CzbS9r2UKqF6pclchrA6lZ1dF+dqObDvA+5ZE2Ty9w0JW3O6B551c6NENd8SB2C3LAcEW
	 86ziGjX7X6O8WA2aILW/YkIUYskBvBgpln19rvG/paqJdq5lElH6bvitavPzLkvYaTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=fail reason="signature verification failed" header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=SM+4TYpC;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB222606A33E;
	Sun, 20 Dec 2026 10:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB222606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=SM+4TYpC
X-UUID: 3b7ae176fc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=LTrUdnmGgs/fZnupjHemofMW2sGt/9GgNQ/89dc9PF4=;
	b=SM+4TYpClwnlzx6/vavckYdQbAoOQKv7CuutRx1fza59dbEw76rD1DO82VBK6HOd4/77bBl+MiB4GQ5T8uv/WlamTtDdIHnJl1xh9RRBqUc7+uwGZQtkASyIW7aM+HexwR9XtKs2XXmIHUJD0xqFH1KIjbNC7Yas7f8Y0pEmv8Q=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:227f9c84-093b-45ee-9f32-5cbcf1643a4a,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:f0efaa54-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b7ae176fc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1911160387; Sun, 20 Dec 2026 18:00:49 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:47 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:46 +0800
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
Subject: [PATCH 09/34] media: mediatek: vcodec: reject stale VP9 reference extents
Date: Sun, 20 Dec 2026 18:00:03 +0800
Message-ID: <20261220100028.2627682-10-kyrie.wu@mediatek.com>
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

VP9 references retain cached dimensions and plane allocations that can
be incompatible with the current CAPTURE layout. Buffer setup uses these
values without rechecking the geometry or available plane capacity before
forming firmware reference descriptors.

Reject zero or oversized cached dimensions and references whose plane
count differs from the current format. Check each data offset against its
plane length, then compare sizeimage with the remaining capacity using
subtraction before obtaining reference DMA addresses.

Return CORE buffer setup errors from the single-buffer helper and propagate
them through single-core setup. This makes the decoder return an error
before publishing its VSI or submitting firmware work, as the split CORE
path already does.

Preserve missing-reference fallback and valid descriptor address and
offset calculations.

Fixes: 5d418351ca8f ("media: mediatek: vcodec: support stateless VP9 decoding")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/decoder/vdec/vdec_vp9_req_lat_if.c | 32 ++++++++++++++-----
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp9_req_lat_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp9_req_lat_if.c
index 04987dcdcd69..818366f6d282 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp9_req_lat_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp9_req_lat_if.c
@@ -1674,6 +1674,7 @@ static int vdec_vp9_slice_setup_core_buffer(struct vdec_vp9_slice_instance *inst
 					    struct vdec_fb *fb,
 					    struct vdec_lat_buf *lat_buf)
 {
+	struct mtk_q_data *q_data = &instance->ctx->q_data[MTK_Q_DATA_DST];
 	struct vb2_buffer *vb;
 	struct vb2_queue *vq;
 	struct vdec_vp9_slice_reference *ref;
@@ -1683,7 +1684,7 @@ static int vdec_vp9_slice_setup_core_buffer(struct vdec_vp9_slice_instance *inst
 	int h;
 	int i;
 
-	plane = instance->ctx->q_data[MTK_Q_DATA_DST].fmt->num_planes;
+	plane = q_data->fmt->num_planes;
 	w = vsi->frame.uh.frame_width;
 	h = vsi->frame.uh.frame_height;
 	if (!w || !h || w > instance->ctx->picinfo.buf_w ||
@@ -1725,6 +1726,19 @@ static int vdec_vp9_slice_setup_core_buffer(struct vdec_vp9_slice_instance *inst
 			memset(&vsi->ref[i], 0, sizeof(vsi->ref[i]));
 		} else {
 			int idx = vb->index;
+			unsigned int p;
+
+			if (!instance->dpb[idx].width || !instance->dpb[idx].height ||
+			    instance->dpb[idx].width > instance->ctx->picinfo.buf_w ||
+			    instance->dpb[idx].height > instance->ctx->picinfo.buf_h ||
+			    vb->num_planes != plane)
+				return -EINVAL;
+			for (p = 0; p < vb->num_planes; p++) {
+				if (vb->planes[p].data_offset > vb2_plane_size(vb, p) ||
+				    q_data->sizeimage[p] > vb2_plane_size(vb, p) -
+							  vb->planes[p].data_offset)
+					return -EINVAL;
+			}
 
 			ref->frame_width = instance->dpb[idx].width;
 			ref->frame_height = instance->dpb[idx].height;
@@ -1742,11 +1756,11 @@ static int vdec_vp9_slice_setup_core_buffer(struct vdec_vp9_slice_instance *inst
 	return 0;
 }
 
-static void vdec_vp9_slice_setup_single_buffer(struct vdec_vp9_slice_instance *instance,
-					       struct vdec_vp9_slice_pfc *pfc,
-					       struct vdec_vp9_slice_vsi *vsi,
-					       struct mtk_vcodec_mem *bs,
-					       struct vdec_fb *fb)
+static int vdec_vp9_slice_setup_single_buffer(struct vdec_vp9_slice_instance *instance,
+					      struct vdec_vp9_slice_pfc *pfc,
+					      struct vdec_vp9_slice_vsi *vsi,
+					      struct mtk_vcodec_mem *bs,
+					      struct vdec_fb *fb)
 {
 	int i;
 
@@ -1773,7 +1787,7 @@ static void vdec_vp9_slice_setup_single_buffer(struct vdec_vp9_slice_instance *i
 	vsi->row_info.buf = 0;
 	vsi->row_info.size = 0;
 
-	vdec_vp9_slice_setup_core_buffer(instance, pfc, vsi, fb, NULL);
+	return vdec_vp9_slice_setup_core_buffer(instance, pfc, vsi, fb, NULL);
 }
 
 static int vdec_vp9_slice_setup_core(struct vdec_vp9_slice_instance *instance,
@@ -1822,7 +1836,9 @@ static int vdec_vp9_slice_setup_single(struct vdec_vp9_slice_instance *instance,
 	if (ret)
 		goto err;
 
-	vdec_vp9_slice_setup_single_buffer(instance, pfc, vsi, bs, fb);
+	ret = vdec_vp9_slice_setup_single_buffer(instance, pfc, vsi, bs, fb);
+	if (ret)
+		goto err;
 	vdec_vp9_slice_setup_seg_buffer(instance, vsi, &instance->seg[0]);
 	vdec_vp9_slice_setup_prob_buffer(instance, vsi);
 
