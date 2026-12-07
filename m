Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680347;
	b=KxTWJSijkjblqG3W9D7B5cpJxES/K22MW6SHomyws+nBqOAZXcoCFj8n0Mvxln4Gu0wB
	 QiOqXniCz41K//trLIlDZTva4h7XDRNWb3I8tok0PFChq5WhzRCBeErmi5Xw8Aj1QFIrq
	 L3Cz/y3M5qO03DQoWB0xcJKfPSJ5f+HvKjBNv8IQj4iT4GegByNeyPLhu/rdIDgGmruZq
	 8+/X1Oc3198pdTNQWl3HuNNNO2XvsZZkGllhJca/+lVmjF0YxTjMl+l+1lo69hUWN2yML
	 nLJMGwfVobWVgiPAXeRXJX33WACq8LIyEFPUEbezfHWhWqNUveK186jD5gVBdCipHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680347;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1PNqF9FmWo/tZ1YqWv4lC2Jg3GfBa1VInVvm8jA6Wts=;
	b=LcGO0Ygfiw5cJ5aDI5cIE3TGe1wX92XXc5ele4B3yUJRClzxA3aal2fnOymjWy+p4vlG
	 40BmOw6k2P4w0gUc4UViOsO45UbXG/P45jtAEZO8kG4tmNlKN5PU5pbq/KpfjO+5BY5qO
	 0XZLAfZlMHald4oL47QWL9jgoMu2Yik75+qrNU+tki3ws/8rtyUnaEEdd1aiscwXjhx9f
	 +3cWE5kZnVALQKbYvjbwFt5uzqeDr8dmjA2SMpiiyxYnt3iWvbfOgJQR9yVkCMkJ3bx0w
	 SN5shSG/Sn2tUFQ9TVE4yjXQm6VfBh9PAfE7UtAKQ4+XFpoU9LcVYcQCZRzE6/VewkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fOEGX/sY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1012E606A32D;
	Mon,  7 Dec 2026 21:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOEGX/sY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993261F00936;
	Mon,  7 Dec 2026 21:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680346;
	bh=1PNqF9FmWo/tZ1YqWv4lC2Jg3GfBa1VInVvm8jA6Wts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fOEGX/sYGPzMo8WiluxuKb2P8pW/RCaY+L45LA4cT7EaLZXe9koLE5N8S3zGNQX/g
	 BDQs8uh4by57h07IpudJxoEav96DYbNqT2UAzwG/3bt2KaxtIAVzwLDtLkptBEAJa/
	 zCiPNuo8+k1TbUmPLiKvsks5gt3X8rGbfij5wTs6jaEmkcXCi3RQUEGLodFEHjEZtD
	 lyWKzvPSyyexmVVlRcmI98JdC6h68MmPhLCGfZrCpbUEait3yU2Prz57lotdDxExu1
	 Tk4L9WW34CqOZhtvz+aGiQYid2Qk4C552qoRBA/Fo0QPT4CEXNbKNOyci42osUCJKg
	 nOfVNgrJAUIhg==
Date: Mon, 7 Dec 2026 15:52:25 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	op-tee@lists.trustedfirmware.org,
	Jens Wiklander <jenswi@kernel.org>, linux-kernel@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v23 1/6] dt-bindings: remoteproc: st,stm32-rproc: Add
 st,rproc-tee
Message-ID: <179668034474.3434112.18068057313752856671.robh@kernel.org>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
 <20261202-rproc_tee_v23-b4-v23-1-bac8e36eb405@foss.st.com>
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
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-1-bac8e36eb405@foss.st.com>


On Wed, 02 Dec 2026 15:48:17 +0100, Arnaud Pouliquen wrote:
> An STM32 remote processor can be controlled in two ways, depending on
> how the secure firmware partitions the system:
> - by the non-secure world, which loads the firmware and drives the MCU
>   reset and hold-boot controls directly (existing binding);
> - by the secure firmware (OP-TEE), which authenticates and loads the
>   firmware and owns the MCU reset and hold-boot controls. These are then
>   not accessible from the non-secure world.
> 
> This ownership is defined per remote processor by the secure firmware
> configuration: the same STM32MP15 can run either configuration depending
> on the secure services.
> 
> Add st,rproc-tee, a reference to the OP-TEE node plus the identifier of
> the remote processor in the secure firmware. When it is present, resets,
> hold boot and the TrustZone syscon must not be described.
> Existing DTS without st,rproc-tee are unaffected: resets stays required
> for them.
> 
> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> ---
> Changes in v23:
> - st,rproc-tee now references the linaro,optee-tz node instead of a
>   dedicated TA node; remoteproc-tee.yaml (v22 1/7) is dropped.
> - Rework st,rproc-tee description to describe the secure firmware
>   ownership.
> - Forbid st,syscfg-tz when st,rproc-tee is present.
> - Example: drop the firmware node and optional syscon properties, use
>   4-space indentation.
> - v22: https://lore.kernel.org/all/20260414152904.1679724-3-arnaud.pouliquen@foss.st.com/
> 
> Changes in v22:
> - New patch: the st,stm32mp1-m4-tee compatible (v21) is replaced by the
>   st,rproc-tee property referencing the OP-TEE remoteproc service.
> ---
>  .../bindings/remoteproc/st,stm32-rproc.yaml        | 50 ++++++++++++++++++----
>  1 file changed, 41 insertions(+), 9 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

