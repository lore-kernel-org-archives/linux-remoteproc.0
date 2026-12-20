Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760858;
	b=F+oGD5H+tJBKz5on8y5O8lJ70vRZWhEsm+ZRwOhhJUSOhNqBctdHq0DqM8UQgFu3DL9D
	 kaYcvlrk1GP+6h+rBJ85kpkWLm+zI8kmDjOr0KIjwE5EtQAdwoJusaxhNW9Lz6D5tZ3Gx
	 +KbHWixzXrutNGkRcQv81d+KinXXlVxmhTrvDLV0m+HD6fzp42N/4IA4Sa1KOA7RdmuSS
	 Z1d9tbzjvrUT0t0tskaPbjrmDK6OuXIXdy9qowUHZrt+ycFv5jkqWyxtlh0ZXwR+MX9/l
	 y14of7DtCJiYylG2xx4L0zIJ3RLgezh51IM0ySx2pK5KXlNBK2fzU73csvh1WQJ7fQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760858;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=FHAF3PAFQEyKSwA8ADwmcyLEaEnXkk7GbHIXYOepEGY=;
	b=no63OPocSPvIhyFV8HDoBqz96ewdiO02u4WoWPwVdEaxMotlkKWw41nX5y43yi/YVfPE
	 Pa+ioh8690Gw/Rd3wYDZaL12C4NhPChCNhp08YJ1BCP8cYDH3Z83lIbNSRuOUwGVVHuXG
	 L9iMxQ92Dz3onEW0lGxnXuSjhLPA8XFOiJ5V57QYHLMth9sfOkYscYJpTZlH6kkWaSGpB
	 3pxusIw8ZILwOaP8FsuB/5WFfzLrfz9u2AAftp1YYlfwNQZlbFkcv4/MMOsZsz2ruWWwv
	 kjCo4Yw+e0yDkBMErGHmjbDja4o2IkbMYTiojGzMVHHQNjt5ja0YW32FFhC7GM+kJYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=GU6PAwHx;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2770660A261B;
	Sun, 20 Dec 2026 10:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2770660A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=GU6PAwHx
X-UUID: 3d7c546efc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=FHAF3PAFQEyKSwA8ADwmcyLEaEnXkk7GbHIXYOepEGY=;
	b=GU6PAwHxGlAkcKAkuzLqRVdOlFxAsI0ji1LVGj6KXiMj1v1J2/V2Mj6gaQRAe5XeX4t2bbrT2BLQGuGrAl4YAG/y/lHH/V7mzT6RCrtDqiXTRPmq0vRBMRNrTyPSp+qrYmQnCVCtK/WWlCb7y6vbw3YDKvHVMzuehezVAPz+VAc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:444112d4-134b-4c29-8e18-fd127954c4bc,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:9f162b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3d7c546efc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2073806301; Sun, 20 Dec 2026 18:00:52 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:51 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:49 +0800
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
Subject: [PATCH 11/34] media: mediatek: vcodec: reject missing active H264 references
Date: Sun, 20 Dec 2026 18:00:05 +0800
Message-ID: <20261220100028.2627682-12-kyrie.wu@mediatek.com>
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

Clear every firmware DPB descriptor before filling H.264 references. The
decoder currently leaves stale address and field values in inactive entries
and continues when an active reference timestamp cannot be found.

Return -EINVAL for a missing active reference and propagate it through both
single-core parameter helpers and the LAT reference-list helper. Have both
CORE layouts use their existing error-completion path before submitting
firmware work. Preserve valid reference addresses, fields and
missing-reference diagnostics.

Validated with 100 extracted-path cases under ASan/UBSan: the baseline
fails 70 cases and the change passes all cases. Three AArch64 H.264 objects
compile without warning or error diagnostics. No hardware test was
performed.

Fixes: 06fa5f757dc5 ("media: mtk-vcodec: vdec: support stateless H.264 decoding")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../decoder/vdec/vdec_h264_req_common.c       | 16 +++++----
 .../decoder/vdec/vdec_h264_req_common.h       |  8 +++--
 .../vcodec/decoder/vdec/vdec_h264_req_if.c    |  7 ++--
 .../decoder/vdec/vdec_h264_req_multi_if.c     | 34 +++++++++++++------
 4 files changed, 42 insertions(+), 23 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.c
index 5ca20d75dc8e..887add366c14 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.c
@@ -43,9 +43,9 @@ void *mtk_vdec_h264_get_ctrl_ptr(struct mtk_vcodec_dec_ctx *ctx, int id)
 	return ctrl->p_cur.p;
 }
 
-void mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
-				 struct slice_api_h264_decode_param *decode_params,
-				 struct mtk_h264_dpb_info *h264_dpb_info)
+int mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
+				struct slice_api_h264_decode_param *decode_params,
+				struct mtk_h264_dpb_info *h264_dpb_info)
 {
 	const struct slice_h264_dpb_entry *dpb;
 	struct vb2_queue *vq;
@@ -55,19 +55,19 @@ void mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
 
 	vq = v4l2_m2m_get_vq(ctx->m2m_ctx, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 
+	memset(h264_dpb_info, 0, sizeof(*h264_dpb_info) * V4L2_H264_NUM_DPB_ENTRIES);
+
 	for (index = 0; index < V4L2_H264_NUM_DPB_ENTRIES; index++) {
 		dpb = &decode_params->dpb[index];
-		if (!(dpb->flags & V4L2_H264_DPB_ENTRY_FLAG_ACTIVE)) {
-			h264_dpb_info[index].reference_flag = 0;
+		if (!(dpb->flags & V4L2_H264_DPB_ENTRY_FLAG_ACTIVE))
 			continue;
-		}
 
 		vb = vb2_find_buffer(vq, dpb->reference_ts);
 		if (!vb) {
 			dev_err(&ctx->dev->plat_dev->dev,
 				"Reference invalid: dpb_index(%d) reference_ts(%lld)",
 				index, dpb->reference_ts);
-			continue;
+			return -EINVAL;
 		}
 
 		/* 1 for short term reference, 2 for long term reference */
@@ -89,6 +89,8 @@ void mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
 				h264_dpb_info[index].y_dma_addr +
 				ctx->picinfo.fb_sz[0];
 	}
+
+	return 0;
 }
 
 void mtk_vdec_h264_copy_sps_params(struct mtk_h264_sps_param *dst_param,
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
index a6d3adc3f958..ee90122a28b8 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
@@ -200,10 +200,12 @@ void *mtk_vdec_h264_get_ctrl_ptr(struct mtk_vcodec_dec_ctx *ctx, int id);
  * @ctx:		v4l2 ctx
  * @decode_params:	slice decode params
  * @h264_dpb_info:	dpb buffer information
+ *
+ * Return: 0 on success, -EINVAL if an active reference buffer is missing.
  */
-void mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
-				 struct slice_api_h264_decode_param *decode_params,
-				 struct mtk_h264_dpb_info *h264_dpb_info);
+int mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
+				struct slice_api_h264_decode_param *decode_params,
+				struct mtk_h264_dpb_info *h264_dpb_info);
 
 /**
  * mtk_vdec_h264_copy_sps_params - get sps params.
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
index 2cefe8d0916b..0e69228a3e7f 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
@@ -107,6 +107,7 @@ static int get_vdec_decode_parameters(struct vdec_h264_slice_inst *inst)
 	u8 *p0_reflist = slice_param->decode_params.ref_pic_list_p0;
 	u8 *b0_reflist = slice_param->decode_params.ref_pic_list_b0;
 	u8 *b1_reflist = slice_param->decode_params.ref_pic_list_b1;
+	int ret;
 
 	dec_params =
 		mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_DECODE_PARAMS);
@@ -135,8 +136,10 @@ static int get_vdec_decode_parameters(struct vdec_h264_slice_inst *inst)
 	mtk_vdec_h264_copy_scaling_matrix(&slice_param->scaling_matrix, scaling_matrix);
 	mtk_vdec_h264_copy_decode_params(&slice_param->decode_params,
 					 dec_params, inst->dpb);
-	mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
-				    slice_param->h264_dpb_info);
+	ret = mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
+					  slice_param->h264_dpb_info);
+	if (ret)
+		return ret;
 
 	/* Build the reference lists */
 	v4l2_h264_init_reflist_builder(&reflist_builder, dec_params, sps,
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
index ea3678e8b19a..1bc2a1410fa7 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
@@ -324,6 +324,7 @@ static int get_vdec_sig_decode_parameters(struct vdec_h264_slice_inst *inst)
 	u8 *p0_reflist = slice_param->decode_params.ref_pic_list_p0;
 	u8 *b0_reflist = slice_param->decode_params.ref_pic_list_b0;
 	u8 *b1_reflist = slice_param->decode_params.ref_pic_list_b1;
+	int ret;
 
 	dec_params =
 		mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_DECODE_PARAMS);
@@ -352,8 +353,10 @@ static int get_vdec_sig_decode_parameters(struct vdec_h264_slice_inst *inst)
 	mtk_vdec_h264_copy_scaling_matrix(&slice_param->scaling_matrix, scaling_matrix);
 
 	mtk_vdec_h264_copy_decode_params(&slice_param->decode_params, dec_params, inst->dpb);
-	mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
-				    slice_param->h264_dpb_info);
+	ret = mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
+					  slice_param->h264_dpb_info);
+	if (ret)
+		return ret;
 
 	/* Build the reference lists */
 	v4l2_h264_init_reflist_builder(&reflist_builder, dec_params, sps, inst->dpb);
@@ -368,9 +371,9 @@ static int get_vdec_sig_decode_parameters(struct vdec_h264_slice_inst *inst)
 	return 0;
 }
 
-static void vdec_h264_slice_fill_decode_reflist(struct vdec_h264_slice_inst *inst,
-						struct vdec_h264_slice_lat_dec_param *slice_param,
-						struct vdec_h264_slice_share_info *share_info)
+static int vdec_h264_slice_fill_decode_reflist(struct vdec_h264_slice_inst *inst,
+					       struct vdec_h264_slice_lat_dec_param *slice_param,
+					       struct vdec_h264_slice_share_info *share_info)
 {
 	struct v4l2_ctrl_h264_decode_params *dec_params = &share_info->dec_params;
 	struct v4l2_ctrl_h264_sps *sps = &share_info->sps;
@@ -381,13 +384,16 @@ static void vdec_h264_slice_fill_decode_reflist(struct vdec_h264_slice_inst *ins
 	u8 *p0_reflist = slice_param->decode_params.ref_pic_list_p0;
 	u8 *b0_reflist = slice_param->decode_params.ref_pic_list_b0;
 	u8 *b1_reflist = slice_param->decode_params.ref_pic_list_b1;
+	int ret;
 
 	mtk_vdec_h264_update_dpb(dec_params, inst->dpb);
 
 	mtk_vdec_h264_copy_decode_params(&slice_param->decode_params, dec_params,
 					 inst->dpb);
-	mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
-				    slice_param->h264_dpb_info);
+	ret = mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
+					  slice_param->h264_dpb_info);
+	if (ret)
+		return ret;
 
 	mtk_v4l2_vdec_dbg(3, inst->ctx, "cur poc = %d\n", dec_params->bottom_field_order_cnt);
 	/* Build the reference lists */
@@ -400,6 +406,8 @@ static void vdec_h264_slice_fill_decode_reflist(struct vdec_h264_slice_inst *ins
 	mtk_vdec_h264_get_ref_list(p0_reflist, v4l2_p0_reflist, reflist_builder.num_valid);
 	mtk_vdec_h264_get_ref_list(b0_reflist, v4l2_b0_reflist, reflist_builder.num_valid);
 	mtk_vdec_h264_get_ref_list(b1_reflist, v4l2_b1_reflist, reflist_builder.num_valid);
+
+	return 0;
 }
 
 static int vdec_h264_slice_alloc_mv_buf(struct vdec_h264_slice_inst *inst,
@@ -594,8 +602,10 @@ static int vdec_h264_slice_core_decode_ext(struct vdec_lat_buf *lat_buf)
 	if (err)
 		goto vdec_dec_end;
 
-	vdec_h264_slice_fill_decode_reflist(inst, &inst->vsi_core_ext->h264_slice_params,
-					    share_info);
+	err = vdec_h264_slice_fill_decode_reflist(inst, &inst->vsi_core_ext->h264_slice_params,
+						  share_info);
+	if (err)
+		goto vdec_dec_end;
 	err = vpu_dec_core(vpu);
 	if (err) {
 		mtk_vdec_err(ctx, "core decode err=%d", err);
@@ -680,8 +690,10 @@ static int vdec_h264_slice_core_decode(struct vdec_lat_buf *lat_buf)
 	vb2_v4l2 = v4l2_m2m_next_dst_buf(ctx->m2m_ctx);
 	v4l2_m2m_buf_copy_metadata(&lat_buf->ts_info, vb2_v4l2);
 
-	vdec_h264_slice_fill_decode_reflist(inst, &inst->vsi_core->h264_slice_params,
-					    share_info);
+	err = vdec_h264_slice_fill_decode_reflist(inst, &inst->vsi_core->h264_slice_params,
+						  share_info);
+	if (err)
+		goto vdec_dec_end;
 
 	err = vpu_dec_core(vpu);
 	if (err) {
