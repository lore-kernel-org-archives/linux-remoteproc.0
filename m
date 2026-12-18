Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611792;
	b=txBN+mJSxq+HW/ZyLNvJECDBzl0NT5wVnjeDgFpsBEvZ2MyTLJzS7oCP+iy0eDvYsv6M
	 +EVyoqe0yXsPOQpevqBsPAOubJsWDf6Pl9tnqjTPvbhulUsRUrkeIyJkkyCtkzVuNlMEw
	 1vXX0k6j3wGAmuY7rjRN7KJ+ECkaPU5iKJ5eVUGbfAofYFFN7LOSWCYAsoQzAcjhLxXp8
	 7IM58e3GJGrHgxePg81dp+FCvNqA2QE88I/bppxEIPus7aDOr1Zu7kvnDZSB66ZwE57Dz
	 MzlrGojJttR5HTUvWTcfDRlk3sehy4s50Fyht1+dEzZVyvkSsaVwEZJU9HbpaKy3lWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4jTPz8e3ZDtqZq4V6moNMedssL+xOjiuCMyK4beilUI=;
	b=2GpVArJ+HQn1tV3te9lLFKzdaoXauZMxStBXFIGgkJBoVJwszCUtBWETI6mIZlS4nohD
	 K7q3i5vHvraFS9O5QBD5lXW4uj1UWHuTvK4IaTGObN9G1b0DQeZV4qt9XKe8RVpWfUQf3
	 GKn2hoJXVj6OGbc2OPOZp+ZqrOX5S0d0EX5a3PN1c/m/Ll8sqwZ9VOd/+HK58sG4z17K4
	 n7GLEfqIJgVL9Q9fQOBsPfV30ZcLz9P/qUjr3WhEWFTtanUHlag39K+tPngdfarZl8pGB
	 3FucTFPzmOwqcmn3W5nRowkFEhgq9LZsty+0jZQWkj2XjQNUFi/5mYJIn8jcOfNFzlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b710E3PZ;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D5F606A684
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 16:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D5F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b710E3PZ
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f03f3631b2so11669245ad.2
        for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797611789; x=1798216589; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4jTPz8e3ZDtqZq4V6moNMedssL+xOjiuCMyK4beilUI=;
        b=b710E3PZUurzlfhH6rywUQck4bx5thor8Qa90M94wWiiTClh7vsYGv+mtN1p5HmISJ
         vBTqbpXYgf2dKL1XKXm1bpa6/oJrjZGPXfdNcckX+dDo8qWqJfIEHazT7m6M7FNwX0Kg
         kcV3VRlfX9qjaRbZhZVEm5wfj9OK9pz7B2/CcpsOiP9AOrBm1XEgi3L7EhV+748ewprx
         /DD4rJQgr79I5HJj0711o0HgPqTocMJF/WI1xGE3FlMQrOqo/UecuMtduk6BIe1dFP5g
         YKbp6BTu1J6gAlXj43AFtaRf13zwesXP/9imOW8UVxbbhy65E9jZpUEmhijpfEYILsxO
         DSpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611789; x=1798216589;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4jTPz8e3ZDtqZq4V6moNMedssL+xOjiuCMyK4beilUI=;
        b=argc+eogdIZeAhFEXD/yMIN2VhsUfR9J/RcvPcqq+v7/cQbNvYGLE628euOlzXIJbI
         uEjVmhVbXZGPsyh4o0PFubpvWgpB21QmA/8xtKZhuWN3SqkA26i2iDc9IAzhO8K1UGMR
         yjXqeXNJEndUJPN3OXv8ZDGBWGJWS/gLUxfUQJ4OyyThutHLxOyCH+/AobMh1AwgapEd
         LGYg3G+cBZ67bBUa3q2JYy/1R9CPWjU2WYkdmAKPAbiqn5ucbY84KQeHL97HhfT1v2Np
         r3sx44rJrOIyqZQEazlytSppimurAi9f8bOli7a9OHbKPRuliXwDibtjpJXSkitfYHon
         y26g==
X-Forwarded-Encrypted: i=1; AL+hErHVAnd0xW9mTpr+BqNFf+bZfa1UvVQeJedaBr6S9pDThmF++xP18pLikfDJFBfcYBdor8Qnjjbr2ASnAqCsxGoQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGetOknWtqaqU0qBVgjrbNkxTdaXDblkfPzJoxtTDiDiM7cu2gh
	uwvaUfrj4+geacS0e9OTJVtWOVNUGn+b1Clb1PusIhEVRLk8fv9Vc8r912YYbYDwrUA=
X-Gm-Gg: AZFdTZf9pm+RLKNT7KsNh23xdWLArUaEEBz4xN+tbPR4ApcIRgeopSbqRfegsYUUP06
	nB69dajj2FjYk2lV79CgJVChE3MwAB7I7QZN2gXd1/11VKXZ5BpIB1Spdx+54GNisZeTXb/IZql
	PtEO/crFGZn9cS8pqO+Iri1vtI03aB/a9AQaqM5eoZSM2ffvf0sFlAq8iOp7gkj8nyRnHWoc3jj
	61g/KoXKAUDNLIg0ZNXuX6w/A5Zj6wAUDgmfs/YVR6B1CLhXLXm9xpO4COJXlGnnt9hr0CgStqb
	HcJfR7cabY9fkSEaOo0i2fu6k/GxHpU3loaIZo8J4wtq5WCPitPhSR1TPesNdCHCOF5lYsFxYNt
	niWXwYsmRIU2DWtI4SQ/Vr9nDtREdfHxmPl2cz9hBk7bJ24x9UkbM8XLy8gpM0wyJnreofOj/Ir
	26NH6FehnMsWOnx+IAUr+50N2R41/JSnes88X+C6TZbD6yxaJ8hcEq2aJJW2POX/mDDPJmrI6pk
	ixQj+5Z6RFl5cUzJy0gP9TdWjrZUurPB2/ocMg6Ca0T8qzpF1cReVbbzlmPLj0a4P9ezKzh9/Qe
	w6KZDFOBMpVQsZegB1Q9nbgJXslDYUu6AL3Yxd/7O1km53A/Kg3T9mn9EN7GVq2bosQ9/hL+zXg
	u
X-Received: by 2002:a17:903:b83:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f56b5380b4mr27437145ad.24.1797611788478;
        Fri, 18 Dec 2026 08:36:28 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:34e4:bd70:3581:42ba])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f516ea1829sm89544305ad.1.2026.12.18.08.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:36:28 -0800 (PST)
Date: Fri, 18 Dec 2026 10:36:25 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Ben Levinsky <ben.levinsky@amd.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, michal.simek@amd.com,
	tanmay.shah@amd.com, linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] remoteproc: amd_mbv_bram: Add RPMsg support
Message-ID: <ayVhCRrvgtLZhFeD@p14s>
References: <20261203175731.661503-1-ben.levinsky@amd.com>
 <20261203175731.661503-5-ben.levinsky@amd.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203175731.661503-5-ben.levinsky@amd.com>

On Thu, Dec 03, 2026 at 09:57:31AM -0800, Ben Levinsky wrote:
> Add RPMsg support using the mailbox framework for virtqueue
> notifications and reserved memory regions for the vrings and buffer
> pool.  Both are optional, the driver can still be used to only load,
> start and stop the remote processor.
> 
> Received notifications are processed in a work item since the mailbox
> RX callback may run in atomic context and the virtio RPMsg receive path
> takes a mutex.
> 
> The mailbox client API doesn't provide stubs when MAILBOX is not
> enabled, hence the new Kconfig dependency.
> 
> Signed-off-by: Ben Levinsky <ben.levinsky@amd.com>
> ---
>  drivers/remoteproc/Kconfig              |   5 +
>  drivers/remoteproc/amd_mbv_bram_rproc.c | 295 +++++++++++++++++++++++-
>  2 files changed, 299 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
> index 70dec8c3fe4e..2d3c51cbcbad 100644
> --- a/drivers/remoteproc/Kconfig
> +++ b/drivers/remoteproc/Kconfig
> @@ -26,10 +26,15 @@ config REMOTEPROC_CDEV
>  config AMD_MBV_BRAM_REMOTEPROC
>  	tristate "AMD MicroBlaze/V BRAM-based remoteproc support"
>  	depends on OF && COMMON_CLK && (GPIOLIB || COMPILE_TEST)
> +	depends on MAILBOX
>  	help
>  	  Say y or m here to support a MicroBlaze/V BRAM-based remote
>  	  processor managed through the remoteproc framework.
>  
> +	  RPMsg communication additionally needs the mailbox controller
> +	  referenced by the mboxes property, such as AMD_PL_MAILBOX, and
> +	  RPMSG_VIRTIO.
> +
>  	  If unsure, say N.
>  
>  config IMX_REMOTEPROC
> diff --git a/drivers/remoteproc/amd_mbv_bram_rproc.c b/drivers/remoteproc/amd_mbv_bram_rproc.c
> index e4a103cf8455..0b54a6cc3e62 100644
> --- a/drivers/remoteproc/amd_mbv_bram_rproc.c
> +++ b/drivers/remoteproc/amd_mbv_bram_rproc.c
> @@ -15,14 +15,19 @@
>   * Reset is controlled via GPIO connected to Processor System Reset IP.
>   */
>  
> +#include <linux/bitmap.h>
>  #include <linux/clk.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/gpio/consumer.h>
> +#include <linux/mailbox/zynqmp-ipi-message.h>
> +#include <linux/mailbox_client.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
> +#include <linux/of_reserved_mem.h>
>  #include <linux/platform_device.h>
>  #include <linux/remoteproc.h>
> +#include <linux/workqueue.h>
>  
>  #include "remoteproc_internal.h"
>  
> @@ -31,13 +36,266 @@
>   * @dev: device pointer
>   * @reset: GPIO descriptor for reset control (active-low)
>   * @clk: processor clock
> + * @rproc: remote processor instance
> + * @tx_client: mailbox client used for virtqueue kicks
> + * @rx_client: mailbox client used for remote notifications
> + * @tx_chan: transmit mailbox channel
> + * @rx_chan: receive mailbox channel
> + * @notify_msgs: persistent mailbox payload storage indexed by notify ID
> + * @pending_notify_ids: notifications awaiting process-context dispatch
> + * @rx_work: work item that dispatches received virtqueue notifications
>   */
>  struct amd_bram_rproc {
>  	struct device *dev;
>  	struct gpio_desc *reset;
>  	struct clk *clk;
> +	struct rproc *rproc;
> +	struct mbox_client tx_client;
> +	struct mbox_client rx_client;
> +	struct mbox_chan *tx_chan;
> +	struct mbox_chan *rx_chan;
> +	struct zynqmp_ipi_message *notify_msgs[256];
> +	DECLARE_BITMAP(pending_notify_ids, 256);
> +	struct work_struct rx_work;
>  };
>  
> +static void amd_bram_rproc_rx_work(struct work_struct *work)
> +{
> +	struct amd_bram_rproc *priv =
> +		container_of(work, struct amd_bram_rproc, rx_work);
> +	unsigned long notifyid;
> +
> +	for_each_set_bit(notifyid, priv->pending_notify_ids,
> +			 ARRAY_SIZE(priv->notify_msgs)) {
> +		clear_bit(notifyid, priv->pending_notify_ids);
> +		if (rproc_vq_interrupt(priv->rproc, notifyid) == IRQ_NONE)
> +			dev_dbg(priv->dev, "no virtqueue for notifyid %lu\n",
> +				notifyid);
> +	}
> +}
> +
> +static void amd_bram_rproc_rx_callback(struct mbox_client *client, void *msg)
> +{
> +	struct amd_bram_rproc *priv =
> +		container_of(client, struct amd_bram_rproc, rx_client);
> +	struct zynqmp_ipi_message *mb_msg = msg;
> +	size_t offset;
> +	u32 notifyid;
> +
> +	if (!msg) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "received mailbox notification without data\n");
> +		return;
> +	}
> +
> +	/* Each notification is one 32-bit notify ID. */
> +	if (!mb_msg->len || mb_msg->len % sizeof(u32)) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "malformed mailbox notification: %zu bytes\n",
> +				     mb_msg->len);
> +		return;
> +	}
> +
> +	for (offset = 0; offset < mb_msg->len; offset += sizeof(u32)) {
> +		memcpy(&notifyid, &mb_msg->data[offset], sizeof(notifyid));
> +		if (notifyid >= ARRAY_SIZE(priv->notify_msgs)) {
> +			dev_warn_ratelimited(priv->dev, "invalid notify id %u\n",
> +					     notifyid);
> +			continue;
> +		}
> +
> +		set_bit(notifyid, priv->pending_notify_ids);
> +	}
> +
> +	schedule_work(&priv->rx_work);
> +}
> +
> +static void amd_bram_rproc_kick(struct rproc *rproc, int vqid)
> +{
> +	struct amd_bram_rproc *priv = rproc->priv;
> +	struct zynqmp_ipi_message *msg;
> +	int ret;
> +
> +	if (!priv->tx_chan) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "cannot kick vq%d: no TX mailbox\n", vqid);
> +		return;
> +	}
> +
> +	if (vqid < 0 || vqid >= ARRAY_SIZE(priv->notify_msgs)) {
> +		dev_err_ratelimited(priv->dev, "invalid notify id %d\n", vqid);
> +		return;
> +	}
> +
> +	/*
> +	 * The mailbox core queues message pointers. Keep each notification word
> +	 * in persistent storage until the controller reports TX completion.
> +	 */
> +	msg = priv->notify_msgs[vqid];
> +	msg->len = sizeof(u32);
> +	memcpy(msg->data, &vqid, sizeof(u32));
> +	/* Order writes to WC vring mappings before notifying the remote. */
> +	wmb();
> +	ret = mbox_send_message(priv->tx_chan, msg);
> +	if (ret < 0)
> +		dev_err_ratelimited(priv->dev, "failed to kick vq%d: %d\n",
> +				    vqid, ret);
> +}
> +
> +static void amd_bram_rproc_free_mboxes(struct amd_bram_rproc *priv)
> +{
> +	if (priv->rx_chan) {
> +		mbox_free_channel(priv->rx_chan);
> +		priv->rx_chan = NULL;
> +	}
> +	if (priv->tx_chan) {
> +		mbox_free_channel(priv->tx_chan);
> +		priv->tx_chan = NULL;
> +	}
> +}
> +
> +static int amd_bram_rproc_request_mboxes(struct amd_bram_rproc *priv)
> +{
> +	int ret;
> +
> +	/* Without mailboxes the driver supports load, start, and stop only. */
> +	if (!of_property_present(priv->dev->of_node, "mboxes"))
> +		return 0;
> +
> +	priv->tx_chan = mbox_request_channel_byname(&priv->tx_client, "tx");
> +	if (IS_ERR(priv->tx_chan)) {
> +		ret = PTR_ERR(priv->tx_chan);
> +		priv->tx_chan = NULL;
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to request tx mailbox\n");
> +	}
> +
> +	priv->rx_chan = mbox_request_channel_byname(&priv->rx_client, "rx");
> +	if (IS_ERR(priv->rx_chan)) {
> +		ret = PTR_ERR(priv->rx_chan);
> +		priv->rx_chan = NULL;
> +		mbox_free_channel(priv->tx_chan);
> +		priv->tx_chan = NULL;
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to request rx mailbox\n");
> +	}
> +
> +	return 0;
> +}
> +
> +static void amd_bram_rproc_release_mboxes(void *data)
> +{
> +	struct amd_bram_rproc *priv = data;
> +
> +	/*
> +	 * Free the channels before cancelling the receive work. RX channel
> +	 * shutdown disables the controller interrupt synchronously, so no
> +	 * notification can queue the work again once it has been cancelled.
> +	 */
> +	amd_bram_rproc_free_mboxes(priv);
> +	cancel_work_sync(&priv->rx_work);
> +}
> +
> +static int amd_bram_rproc_reserved_mem_count(struct amd_bram_rproc *priv)
> +{
> +	struct device_node *np = priv->dev->of_node;
> +
> +	if (!of_property_present(np, "memory-region"))
> +		return 0;
> +
> +	return of_reserved_mem_region_count(np);
> +}
> +
> +static int amd_bram_rproc_get_reserved_mem(struct amd_bram_rproc *priv, int i,
> +					   const char **name,
> +					   struct resource *res)
> +{
> +	struct device_node *np = priv->dev->of_node;
> +	int ret;
> +
> +	ret = of_property_read_string_index(np, "memory-region-names", i, name);
> +	if (ret)
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to read memory-region name %d\n", i);
> +
> +	ret = of_reserved_mem_region_to_resource(np, i, res);
> +	if (ret)
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to parse memory-region %d\n", i);
> +
> +	/* The remote uses the physical address as device address. */
> +	if (res->end > U32_MAX)
> +		return dev_err_probe(priv->dev, -EINVAL,
> +				     "memory-region %d %pR is above 4 GiB\n",
> +				     i, res);
> +
> +	return 0;
> +}
> +
> +/* Validate all regions so that nothing is registered if one is invalid. */
> +static int amd_bram_rproc_check_reserved_mem(struct amd_bram_rproc *priv)
> +{
> +	struct resource res;
> +	const char *name;
> +	int count;
> +	int ret;
> +	int i;
> +
> +	count = amd_bram_rproc_reserved_mem_count(priv);
> +	if (count < 0)
> +		return count;
> +
> +	for (i = 0; i < count; i++) {
> +		ret = amd_bram_rproc_get_reserved_mem(priv, i, &name, &res);

Here we have a function with the word 'get' that is part of another function
that is supposed to 'check' the reserved memory.  This his highly confusing.

> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int amd_bram_rproc_add_reserved_mem(struct rproc *rproc)
> +{
> +	struct amd_bram_rproc *priv = rproc->priv;
> +	struct rproc_mem_entry *mem;
> +	int count;
> +	int ret;
> +	int i;
> +
> +	count = amd_bram_rproc_reserved_mem_count(priv);

This is already called in function amd_bram_rproc_check_reserved_mem()... 

> +	if (count < 0)
> +		return count;
> +
> +	for (i = 0; i < count; i++) {
> +		struct resource res;
> +		const char *name;
> +
> +		ret = amd_bram_rproc_get_reserved_mem(priv, i, &name, &res);

... and so is this.

I left another comment below but otherwise I will not continue reviewing this
set.  There is too much unchecked AI generated code and I do not have the
bandwidth (nor the interest) to deal with that.

> +		if (ret)
> +			return ret;
> +
> +		if (!strcmp(name, "vdev0buffer"))
> +			mem = rproc_of_resm_mem_entry_init(priv->dev, i,
> +							   resource_size(&res),
> +							   res.start, name);
> +		else
> +			mem = rproc_mem_entry_init(priv->dev, NULL,
> +						   (dma_addr_t)res.start,
> +						   resource_size(&res), res.start,
> +						   rproc_mem_entry_ioremap_wc,
> +						   rproc_mem_entry_iounmap,
> +						   "%s", name);
> +		if (!mem)
> +			return -ENOMEM;
> +
> +		rproc_add_carveout(rproc, mem);
> +		rproc_coredump_add_segment(rproc, res.start, resource_size(&res));
> +		dev_dbg(priv->dev, "reserved memory carveout %pR\n", &res);
> +	}
> +
> +	return 0;
> +}
> +
>  static int amd_bram_rproc_prepare(struct rproc *rproc)
>  {
>  	struct amd_bram_rproc *priv = rproc->priv;
> @@ -68,6 +326,10 @@ static int amd_bram_rproc_prepare(struct rproc *rproc)
>  		return ret;
>  	}
>  
> +	ret = amd_bram_rproc_check_reserved_mem(priv);
> +	if (ret)
> +		return ret;
> +
>  	mem = rproc_mem_entry_init(priv->dev, NULL, (dma_addr_t)res.start,
>  				   resource_size(&res), da,
>  				   rproc_mem_entry_ioremap_wc,
> @@ -79,7 +341,7 @@ static int amd_bram_rproc_prepare(struct rproc *rproc)
>  	rproc_add_carveout(rproc, mem);
>  	rproc_coredump_add_segment(rproc, da, resource_size(&res));
>  
> -	return 0;
> +	return amd_bram_rproc_add_reserved_mem(rproc);
>  }
>  
>  static int amd_bram_rproc_start(struct rproc *rproc)
> @@ -116,6 +378,9 @@ static int amd_bram_rproc_stop(struct rproc *rproc)
>  		dev_err(priv->dev, "failed to assert reset: %d\n", ret);
>  		return ret;
>  	}
> +	cancel_work_sync(&priv->rx_work);
> +	bitmap_zero(priv->pending_notify_ids,
> +		    ARRAY_SIZE(priv->notify_msgs));
>  
>  	/* Disable clock after asserting reset */
>  	clk_disable_unprepare(priv->clk);
> @@ -139,6 +404,8 @@ static const struct rproc_ops amd_bram_rproc_ops = {
>  	.sanity_check	= rproc_elf_sanity_check,
>  	.get_boot_addr	= rproc_elf_get_boot_addr,
>  	.parse_fw	= amd_bram_rproc_parse_fw,
> +	.find_loaded_rsc_table = rproc_elf_find_loaded_rsc_table,
> +	.kick		= amd_bram_rproc_kick,
>  };
>  
>  static int amd_bram_rproc_probe(struct platform_device *pdev)
> @@ -148,6 +415,7 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
>  	const char *fw_name = NULL;
>  	struct rproc *rproc;
>  	int ret;
> +	int i;
>  
>  	ret = rproc_of_parse_firmware(dev, 0, &fw_name);
>  	if (ret < 0 && ret != -EINVAL)
> @@ -161,6 +429,8 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
>  
>  	priv = rproc->priv;
>  	priv->dev = dev;
> +	priv->rproc = rproc;
> +	INIT_WORK(&priv->rx_work, amd_bram_rproc_rx_work);
>  
>  	/* Get the processor clock */
>  	priv->clk = devm_clk_get(dev, NULL);
> @@ -178,6 +448,29 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
>  		return dev_err_probe(dev, PTR_ERR(priv->reset),
>  				     "failed to get reset gpio\n");
>  
> +	priv->tx_client.dev = dev;
> +	priv->tx_client.tx_block = false;
> +	priv->tx_client.knows_txdone = false;
> +	priv->rx_client.dev = dev;
> +	priv->rx_client.rx_callback = amd_bram_rproc_rx_callback;
> +	for (i = 0; i < ARRAY_SIZE(priv->notify_msgs); i++) {
> +		priv->notify_msgs[i] =
> +			devm_kzalloc(dev, struct_size(priv->notify_msgs[i],
> +						      data, sizeof(u32)),
> +				     GFP_KERNEL);
> +		if (!priv->notify_msgs[i])
> +			return -ENOMEM;
> +	}

Move the above in amd_bram_rproc_request_mboxes().

> +
> +	ret = amd_bram_rproc_request_mboxes(priv);
> +	if (ret)
> +		return ret;
> +
> +	/* Registered before the rproc, so it runs after the rproc is stopped. */
> +	ret = devm_add_action_or_reset(dev, amd_bram_rproc_release_mboxes, priv);
> +	if (ret)
> +		return ret;
> +
>  	rproc->auto_boot = false;
>  
>  	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
> -- 
> 2.34.1
> 
