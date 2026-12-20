Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760849;
	b=IJvXS5ZhGYt4N0yuvm7dvE+F/km/g8EIOZe7fZNK1L4/QjerDE+XgAOdXdGYzJL45+BN
	 Ahl9z3uwvfdk256+n81vys6riqZr8CzEyhCJGEGfwQqIKQoknYv6AYz+ZocWp06kXp3Vg
	 UAFeZU3kn7yBI3p5ni5NK/eiuSrifXFUznyX+zvEfe/r8HIT3EAy5+Gqe1GcNQzd32CuL
	 tjd5HebVo1LdaSnFucV+8VXGT8q/pZ71RoHRlOJu0RUFI/1CUazfxF+WDubdn/G6IbVbO
	 xsHzh9Hfhy/K6auwMELfVeWVSyplepW3wG5WwPbGqJ1x5i+Q6Ab0/OfwyNRrbxlONjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760849;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=qbfvr8Pg+/JN7T8AcyDFa0F46sYqJ+I0/RvZ/1M3aW4=;
	b=ljfqTz636BOF8oYmu5NhzDhNRlL5nuGTzux9E1BglHjNMQVxa9swfU9zeaj77y5+ZGJe
	 80VzuqL2C/ecW1GrrvIKoWoT8quuqfDy5Nsv0gtueBRgOmzUwrhgQVsVU5g125S1rql8a
	 xRDZdTqMy+GsZPlqE5BBmsvGjQi0JxBSTnJ2SQ1HixZ7EtlxVhuVCrUt/0wLxhhioMLtY
	 6VNbPgNu1HBSCeJEh2x3UuHWAfJQw/n/j2yAmFB2E968GOBJ0tywYY9TlLNLXuVaSWM1u
	 dH3FUFgYl54UCoYmJAjnhGf28zr8pvEjphQObjooiL0osVQF67FA5NqCwEi0yfAMOXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=fail reason="signature verification failed" header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="gUkC/Kgi";
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A615B606A33E;
	Sun, 20 Dec 2026 10:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A615B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gUkC/Kgi
X-UUID: 3797c98efc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=HE1m0cjrU4h3dLkvmoaw4IXo2JmLsdRiDaP+7PCR6s0=;
	b=gUkC/KgiyviMygDnmsyh1uiR+BGmDgTEKrqRTR5IRbRBjEw9csuxyfMS86OTKRSNChil8KGqBA5In7aljsbTSH4Qn607tohkyiqwry3W1fK1ETQNV2546jFmAFhlzRZTBn/VYBLVnqLRipveO2pL1v0YFDoOSU+Y2aqKRYO/Krk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:4ba2d9cf-0cae-48fb-9ae3-f1776a88cb49,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:52de9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3797c98efc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1757754533; Sun, 20 Dec 2026 18:00:42 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:40 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:39 +0800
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
Subject: [PATCH 05/34] media: mediatek: vcodec: validate AV1 tile DMA ranges
Date: Sun, 20 Dec 2026 17:59:59 +0800
Message-ID: <20261220100028.2627682-6-kyrie.wu@mediatek.com>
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

AV1 tile-group controls provide the byte offset and size of each tile.
The decoder copies these values into the firmware tile group and uses
them to build DMA descriptors without validating the submitted bitstream
range or the descriptor's 32-bit bit count. Checking only the flattened
tile index also permits out-of-range row or column values to alias a
valid index.

Pass the submitted bitstream to tile-group setup. Validate row and column
independently, reject empty tiles and offsets outside the bitstream, and
compare the tile size against the remaining bytes by subtraction. Bound
the size before converting it to the descriptor's bit count.

Perform these checks for both the original and extended firmware layouts,
before working-buffer allocation and tile-descriptor publication.

Fixes: 2f5d0aef37c6 ("media: mediatek: vcodec: support stateless AV1 decoder")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/decoder/vdec/vdec_av1_req_lat_if.c  | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
index ccd72deb3303..289fa3cf0531 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
@@ -4,6 +4,7 @@
  * Author: Xiaoyong Lu <xiaoyong.lu@mediatek.com>
  */
 
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <media/videobuf2-dma-contig.h>
@@ -1424,7 +1425,8 @@ struct vdec_av1_slice_tile_group *vdec_av1_get_tile_group(struct vdec_av1_slice_
 }
 
 static int vdec_av1_slice_setup_tile_group(struct vdec_av1_slice_instance *instance,
-					   struct vdec_av1_slice_vsi *vsi)
+					   struct vdec_av1_slice_vsi *vsi,
+					   const struct mtk_vcodec_mem *bs)
 {
 	struct v4l2_ctrl_av1_tile_group_entry *ctrl_tge;
 	struct vdec_av1_slice_tile_group *tile_group;
@@ -1453,13 +1455,23 @@ static int vdec_av1_slice_setup_tile_group(struct vdec_av1_slice_instance *insta
 	}
 
 	for (i = 0; i < tge_size; i++) {
-		if (i != ctrl_tge[i].tile_row * vsi->frame.uh.tile.tile_cols +
+		if (ctrl_tge[i].tile_row >= tile->tile_rows ||
+		    ctrl_tge[i].tile_col >= tile->tile_cols ||
+		    i != ctrl_tge[i].tile_row * vsi->frame.uh.tile.tile_cols +
 		    ctrl_tge[i].tile_col) {
 			mtk_vdec_err(instance->ctx, "invalid tge info %d, %d %d %d\n",
 				     i, ctrl_tge[i].tile_row, ctrl_tge[i].tile_col,
 				     vsi->frame.uh.tile.tile_rows);
 			return -EINVAL;
 		}
+		if (!ctrl_tge[i].tile_size || ctrl_tge[i].tile_offset >= bs->size ||
+		    ctrl_tge[i].tile_size > bs->size - ctrl_tge[i].tile_offset ||
+		    ctrl_tge[i].tile_size > (U32_MAX >> 3)) {
+			mtk_vdec_err(instance->ctx, "invalid tile %d offset %u size %u bs size %zu\n",
+				     i, ctrl_tge[i].tile_offset, ctrl_tge[i].tile_size,
+				     bs->size);
+			return -EINVAL;
+		}
 		tile_group->tile_size[i] = ctrl_tge[i].tile_size;
 		tile_group->tile_start_offset[i] = ctrl_tge[i].tile_offset;
 	}
@@ -1789,7 +1801,7 @@ static int vdec_av1_slice_setup_lat(struct vdec_av1_slice_instance *instance,
 	if (ret)
 		return ret;
 
-	ret = vdec_av1_slice_setup_tile_group(instance, vsi);
+	ret = vdec_av1_slice_setup_tile_group(instance, vsi, bs);
 	if (ret)
 		return ret;
 
