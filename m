Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798467772;
	b=NmS9C2IS6X7iIqMDg95pwQ/MxnKXe4xd3VKDp3wX147W0GR3dYJM05Fkdovui8NMq9Lt
	 oBmfHkm9cEfslAjarblIwCAGRDkMYFAm+xkEchHrO4PMF9gF9SXqfkA3EzoddmGZlFq6e
	 oVMmzm81cjx8CyN2JB0VS3NDVpGeou4NXgko9/la6OsaZhJHK17D6QEl/tpQzRJT2qu3V
	 M8PRLl45U5bCtXl4hSRalALY3gWEzhy29CxXTh8LOwpcFm8UW3+kCkqMSwBawM8WHj8Wx
	 z0EMzn3c52a9/osU+T6dMZtJQ86VEQ/Jmjakj5cgxCnbMRfrc8nKxNyJyPpnJOoCq6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467772;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MOOUno0XrVCzHjAg7GWL5FZpiekuKxI3HUcohak1jBM=;
	b=OOkiRHLIuqTQ29ahfrVB69crhyfuHh7pjbOlvw+m8mZ9ZFNTOB0jLUBeoqEY6RHbZxEY
	 enW62455WGgYCD5m0xN9sbfQAVhwBKRz7rJEAr5tg9S7njwVBk4/y6qgKRIRT1Gp+4aCg
	 NuWBBGBdcdiEpFycJDQDsRLRVBt/z0nKlUgNG+cI+WkhDHzw/aXXbN65usroLhEcKEMHx
	 vM9xWDyuQ1UhhbF+CYGqrOJAZR7/hEmObp/ohzNJuWEyrrxxlCUoKWbvuUQJ6Ek/g709g
	 VGprx+OMs/+tyA/T9vaapFWfMcgaogpvemMg+JVGuIlVmbyPMClXwG1H8DxYoKdkAXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp5ZxdS3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E880A606A6A9;
	Mon, 28 Dec 2026 14:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp5ZxdS3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798467771;
	b=wjFl8rVkhrRHO7CypIj7MZDiXFp8vOCQoXnmC8DMP2WCZLY/6tc3NHhVAQNc59No6MzN
	 5XIrhjOqIQHMjB5Rutnyzts9nRr5XQ3oCAp1C1UNVdgDwaIln6rpZaCLefSaqDta2POy6
	 8akNenq+TvCcn6rF9wwOuNqKoc4RAlA1gg1PdiYmHvVvVKbLNfoe7j3XompVV22p08Fr7
	 WxzyDw5mfbF3vXQrCEMH6ChCxUAiO9hlUmoubtfIp7xFt8b9SDH8dX13z4MwAWZWCChtE
	 ele2jFSg3Q9O3VfnpCT8vI3RFgiLiT8Xb+uCo2rLCIjFmxnpIz+NQ+LulRIsZsnDLQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798467771;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MOOUno0XrVCzHjAg7GWL5FZpiekuKxI3HUcohak1jBM=;
	b=c4Hy66RALzSK1JPdDAWIrY/ZmjT2uuiMO9/YvGcTx0MULAFPKTaVCJaKD+jWzpfF/Gy3
	 O8Mbol0N/Dr+Zz5nlwYfF35xPuvIgTN3S34vnMgft/nZ2aSSy6I2k/dNQ3OrHeak3oyOz
	 RA950mPFZI3F5jAbLR3CuJ7pn4//yLQOnNOHu0PE1YRg2j5H+q49p52Dp40Qw48eKlEnc
	 cCM0GpkQ1FgGE+bqzzgBKvEbl2BBWM8Ea5Uwjh0rA9S7zBV92JVLySLM9XHtONHRSPkEg
	 wQPxY+ucCf6VOextPW+O8x0M8oYT68nfU6crkQBeqohZbmKjrYstWSdN04kJtjCkw6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 309301F000DC;
	Mon, 28 Dec 2026 14:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467771;
	bh=MOOUno0XrVCzHjAg7GWL5FZpiekuKxI3HUcohak1jBM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Kp5ZxdS39ah4rCDfEEuNFerGAZmyunLNrCZFEFNPHmpPgtgre7s2gLHi7kTQxclUh
	 G7ZeKjWQbtNkbmdlhIYBRJC8ZYMMj3H7wVFT9pnChS3cFI+mlHbigIP44T8RphQEkS
	 nZGpuPVq08de4Dk0P9N95SOGbp/kXbpjNZAnWhNa/5ZfKJi7SFyZS+I34DE6mCiwQp
	 nay+ywcPLEtEg0iD4pISSdNlukO74pVsr9KprWDzee+34sgs27ctUWnHjLjQ+Lcryt
	 nAXk+KiUMjI5g/Q2GizuwhXtM2eRk6TxzhURoiPp7nua8MwkART9Yy1kz6FCNHfo0x
	 2LSUK+fMggm/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AFD185838B;
	Mon, 28 Dec 2026 14:22:50 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 28 Dec 2026 15:22:52 +0100
Subject: [PATCH 4/4] rpmsg: qcom_smd: Receive packets larger than the fifo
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
Message-Id: <20261228-smd-rx-fixes-send-v1-4-fe09cb9bc14d@atlr-engineering.com>
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
In-Reply-To: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Stephan Gerhold <stephan@gerhold.net>, 
 Olivier Pinard <olivierpinard92@gmail.com>, 
 linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798467768; l=4080;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=ltVJJA9dS5TpFHcGURkDhPN1OPHSIc4taSbBrQgGPco=;
 b=lq5t0nsQihS0SCVrSxVdyu54FWcoR5TcssXXHe3V+pu3gPptD9Ozjr91DMw9ZKNK75It3n1Ea
 WINpA/hdnf0B2rr/XSMYisfzuUEPqBfgKPI7KrocEFpthN8vfSBLXwL
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

The driver only reads a packet once all of it is in the fifo, so a larger
one blocks the channel.

The modem of the Fairphone 2 sends GPS satellite lists of up to 1197
bytes on DATA5_CNTL, which has a 1024 byte fifo. /dev/wwan0qmi0 is then
dead until it is reopened.

Read such a packet in pieces. Without memory for it, read and drop it, so
that the next ones still arrive.

Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
 drivers/rpmsg/qcom_smd.c | 60 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 08c889321b23..7f4c0d547aa7 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -193,6 +193,8 @@ struct qcom_smd_endpoint {
  * @cb:			callback function registered for this channel
  * @recv_lock:		guard for rx info modifications and cb pointer
  * @pkt_size:		size of the currently handled packet
+ * @pkt_buf:		buffer for collecting a large packet
+ * @pkt_received:	number of bytes of a large packet collected so far
  * @drvdata:		driver private data
  * @list:		lite entry for @channels in qcom_smd_edge
  */
@@ -222,6 +224,8 @@ struct qcom_smd_channel {
 	spinlock_t recv_lock;
 
 	unsigned int pkt_size;
+	void *pkt_buf;
+	unsigned int pkt_received;
 
 	void *drvdata;
 
@@ -405,6 +409,7 @@ static void qcom_smd_channel_reset(struct qcom_smd_channel *channel)
 
 	channel->state = SMD_CHANNEL_CLOSED;
 	channel->pkt_size = 0;
+	channel->pkt_received = 0;
 }
 
 /*
@@ -574,6 +579,55 @@ static int qcom_smd_channel_recv_single(struct qcom_smd_channel *channel)
 	return 0;
 }
 
+/* The remote can keep the last word of the fifo free, so more never fits */
+static bool qcom_smd_channel_pkt_is_large(struct qcom_smd_channel *channel)
+{
+	return channel->pkt_size > channel->fifo_size - sizeof(u32);
+}
+
+/*
+ * Collect the available part of a large packet, deliver it once complete
+ */
+static int qcom_smd_channel_recv_large(struct qcom_smd_channel *channel,
+				       unsigned int avail)
+{
+	struct rpmsg_endpoint *ept = &channel->qsept->ept;
+	unsigned int len = min(avail, channel->pkt_size - channel->pkt_received);
+	int ret;
+
+	if (len && !channel->pkt_received) {
+		channel->pkt_buf = kmalloc(channel->pkt_size, GFP_ATOMIC | __GFP_NOWARN);
+		if (!channel->pkt_buf)
+			dev_err_ratelimited(&channel->edge->dev,
+					    "%s: dropping packet of %u bytes\n",
+					    channel->name, channel->pkt_size);
+	}
+
+	/* Without a buffer still read the packet, or the channel stalls */
+	if (channel->pkt_buf)
+		qcom_smd_channel_peek(channel, channel->pkt_buf + channel->pkt_received, len);
+	if (len)
+		qcom_smd_channel_advance(channel, len);
+	channel->pkt_received += len;
+
+	if (channel->pkt_received < channel->pkt_size)
+		return -EAGAIN;
+
+	if (channel->pkt_buf) {
+		ret = ept->cb(ept->rpdev, channel->pkt_buf, channel->pkt_size,
+			      ept->priv, RPMSG_ADDR_ANY);
+		if (ret < 0)
+			return ret;
+	}
+
+	kfree(channel->pkt_buf);
+	channel->pkt_buf = NULL;
+	channel->pkt_received = 0;
+	channel->pkt_size = 0;
+
+	return 0;
+}
+
 /*
  * Per channel interrupt handling
  */
@@ -618,6 +672,10 @@ static bool qcom_smd_channel_intr(struct qcom_smd_channel *channel)
 			qcom_smd_channel_peek(channel, &pktlen, sizeof(pktlen));
 			qcom_smd_channel_advance(channel, SMD_PACKET_HEADER_LEN);
 			channel->pkt_size = le32_to_cpu(pktlen);
+		} else if (qcom_smd_channel_pkt_is_large(channel)) {
+			ret = qcom_smd_channel_recv_large(channel, avail);
+			if (ret)
+				break;
 		} else if (channel->pkt_size && avail >= channel->pkt_size) {
 			ret = qcom_smd_channel_recv_single(channel);
 			if (ret)
@@ -826,6 +884,8 @@ static void qcom_smd_channel_close(struct qcom_smd_channel *channel)
 
 	kfree(channel->bounce_buffer);
 	channel->bounce_buffer = NULL;
+	kfree(channel->pkt_buf);
+	channel->pkt_buf = NULL;
 	spin_unlock_irqrestore(&channel->recv_lock, flags);
 }
 

-- 
2.43.0


